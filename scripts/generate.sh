#!/usr/bin/env bash
# Usage: scripts/generate.sh [spec-url-or-file]   (default: production v1 spec; CI passes spec/openapi.json)
set -euo pipefail
cd "$(dirname "$0")/.."

SRC="${1:-https://zid.store/api/v1/openapi.json}"
IMAGE="openapitools/openapi-generator-cli:v7.17.0"

if [[ "$SRC" == http* ]]; then curl -fsSL "$SRC" -o spec/openapi.json
elif [[ "$SRC" != spec/openapi.json ]]; then cp "$SRC" spec/openapi.json; fi
python3 scripts/normalize_spec.py spec/openapi.json spec/vitrin.json

# gen <generator> <target dir in the package> <source dir inside the generated project> <extra args...>
gen() {
  rm -rf .gen "$2"
  docker run --rm -u "$(id -u):$(id -g)" -v "$PWD:/w" "$IMAGE" generate \
    -i /w/spec/vitrin.json -g "$1" -o /w/.gen --skip-validate-spec \
    --global-property skipFormModel=false,apiDocs=false,modelDocs=false,apiTests=false,modelTests=false \
    "${@:4}" >/dev/null
  mkdir -p "$(dirname "$2")" && mv ".gen/$3" "$2"
}

gen typescript-fetch js/src/generated "" \
  --additional-properties=supportsES6=true,modelPropertyNaming=original,importFileExtension=.js
rm -rf .gen js/src/generated/.openapi-generator js/src/generated/.openapi-generator-ignore

# Dart: one package with the generated code inside it (pub cannot resolve a path dependency inside a git dependency).
gen dart-dio flutter/lib/src/generated lib/src/generated \
  --additional-properties=pubName=zid_mobile_sdks,pubLibrary=zid_mobile_sdks,sourceFolder=src/generated
mv .gen/lib/zid_mobile_sdks.dart flutter/lib/src/generated/generated.dart && rm -rf .gen
# Commit the built_value output: a package's users cannot run build_runner inside a dependency.
# Root in the container: the image's Flutter SDK writes its own cache. Same version as CI.
docker run --rm -v "$PWD/flutter:/w" -w /w ghcr.io/cirruslabs/flutter:3.44.0 \
  sh -c 'git config --global --add safe.directory "*" && flutter pub get --enforce-lockfile >/dev/null && dart run build_runner build --delete-conflicting-outputs >/dev/null'

gen kotlin android/src/generated/kotlin src/main/kotlin \
  --additional-properties=packageName=sa.zid.storefront.api,library=jvm-okhttp4
rm -rf .gen
# Vitrin sends UTC datetimes with no offset (`2026-09-27T00:00:00`), which ISO_OFFSET_DATE_TIME rejects (iOS: VitrinDateFormatter).
sed -i.bak 's/return OffsetDateTime.parse(value, DateTimeFormatter.ISO_OFFSET_DATE_TIME)/return runCatching { OffsetDateTime.parse(value, DateTimeFormatter.ISO_OFFSET_DATE_TIME) }.getOrElse { java.time.LocalDateTime.parse(value).atOffset(java.time.ZoneOffset.UTC) }/' \
  android/src/generated/kotlin/sa/zid/storefront/api/infrastructure/OffsetDateTimeAdapter.kt
rm android/src/generated/kotlin/sa/zid/storefront/api/infrastructure/OffsetDateTimeAdapter.kt.bak

# useClasses: Product.selected_variant is a Product, and a Swift struct cannot hold itself.
# The rename: FastAPI's ValidationError collides with the runtime's own type of that name.
gen swift6 ios/Sources/ZidMobileSDKs/Generated Sources/ZidStorefrontAPI \
  --additional-properties=projectName=ZidStorefrontAPI,responseAs=AsyncAwait,useClasses=true \
  --model-name-mappings ValidationError=APIValidationError
rm -rf .gen
