# Release

One package per package manager, one version for all of them. Each package holds the API client and the UI layer,
and an app imports only the part it needs.

| Manager | Package | API client | UI (screens, kit pages, login and checkout WebViews) |
| --- | --- | --- | --- |
| npm | `@zidsa/mobile-sdks` | `import { BrandsApi } from '@zidsa/mobile-sdks'` | `import { ZidScreen } from '@zidsa/mobile-sdks/react-native'` |
| Swift Package Manager | `ZidMobileSDKs` | product `ZidMobileSDKs`, `import ZidMobileSDKs` | product `ZidMobileSDKsUI`, `import ZidMobileSDKsUI` |
| Maven Central (Gradle) | `sa.zid:mobile-sdks` | `sa.zid.storefront.api.*` and `Storefront` | `sa.zid.storefront` (`ZidScreen` and the WebViews, Compose) |
| pub.dev | `zid_mobile_sdks` | `package:zid_mobile_sdks/api.dart` | `package:zid_mobile_sdks/ui.dart` (`zid_mobile_sdks.dart` is both) |

The React Native peers (`react`, `react-native`, `react-native-webview`) are optional, so a Node or web app installs
`@zidsa/mobile-sdks` without them. On Android the UI and the client ship in one artifact: R8 drops the parts an app
does not use.

## Install

```sh
npm install @zidsa/mobile-sdks
flutter pub add zid_mobile_sdks
```

```kotlin
// build.gradle.kts
dependencies { implementation("sa.zid:mobile-sdks:<version>") }
```

```swift
// Package.swift
.package(url: "https://github.com/zidsa/mobile-sdks", from: "<version>"),
// in the target:
.product(name: "ZidMobileSDKs", package: "mobile-sdks"),
.product(name: "ZidMobileSDKsUI", package: "mobile-sdks"),
```

## Cut a release

1. Bump the version in `js/package.json`, `flutter/pubspec.yaml` and `android/build.gradle.kts` (`version = "..."`).
2. Add a `## <version>` section to `CHANGELOG.md` and `flutter/CHANGELOG.md`.
3. Merge that to `master`, then push the tag: `git tag v<version> && git push origin v<version>`.

The tag runs `.github/workflows/release.yml`. Its `version` job refuses a tag whose version a file above does not
carry, then CI runs on the tag, then three jobs publish in parallel:

| Job | Registry | How it signs in |
| --- | --- | --- |
| `npm` | registry.npmjs.org, scope `@zidsa` | secret `NPM_TOKEN` (granular token, publish on `@zidsa/mobile-sdks`); provenance once the repo is public |
| `pub` | pub.dev | GitHub OIDC (pub.dev automated publishing, tag pattern `v{{version}}`); no secret |
| `maven` | Maven Central through the Central Portal, namespace `sa.zid` | secrets `MAVEN_CENTRAL_USERNAME`, `MAVEN_CENTRAL_PASSWORD` (a Portal user token), `SIGNING_KEY` (armored GPG private key), `SIGNING_PASSWORD` |

The `npm` job runs `npm publish --@zidsa:registry=https://registry.npmjs.org/` from `js/`. It pins the scope because the
repo `.npmrc` maps `@zidsa` to GitHub Packages for consumers, and a scope mapping beats `--registry`.

The first version of a package is an exception for pub.dev: pub.dev lets only a user create a package, so the `pub` job
fails on the very first tag with `Only users are allowed to upload new packages`. A publisher admin uploads that first
version by hand (`dart pub publish` from `flutter/`), turns on automated publishing for the package (repository
`zidsa/mobile-sdks`, tag pattern `v{{version}}`), and every later tag publishes from CI.

Swift has no registry: the `v<version>` tag is the release, and SPM reads it as version `<version>`. A job that fails can be re-run from the Actions page; npm,
pub.dev and Maven Central each refuse a version that is already there, so a re-run never publishes twice.

To check a release before the tag, run these; none of them uploads anything:

```sh
pnpm install && pnpm build && (cd js && npm pack --dry-run)
(cd flutter && dart pub publish --dry-run)
(cd android && gradle publishToMavenLocal)   # writes ~/.m2/repository/sa/zid/mobile-sdks/<version>/
swift build --product ZidMobileSDKs && swift build --product ZidMobileSDKsUI
```

## Accounts

| Registry | Account | Owner |
| --- | --- | --- |
| npm | org `zidsa` | Zid maintainers |
| pub.dev | uploader and automated publishing for `zid_mobile_sdks` | Zid maintainers (developers@zid.sa) |
| Maven Central | Central Portal account, namespace `sa.zid` (verified by a DNS TXT on `zid.sa`) | Zid maintainers |
| GPG | signing key for developers@zid.sa, public key on keyserver.ubuntu.com and keys.openpgp.org | Zid maintainers |
| GitHub | the four secrets above on `zidsa/mobile-sdks` | repo admins |

## Yank or deprecate

Every registry keeps a published version forever. Fix forward with a new version; use these to warn people off one.

| Registry | Command |
| --- | --- |
| npm | `npm deprecate @zidsa/mobile-sdks@<version> "<why>"`. `npm unpublish` works only within 72 hours and blocks that version number for good. |
| pub.dev | package admin page, Versions, Retract (within 7 days), or mark the package discontinued |
| Maven Central | no removal. Publish a fixed version. |
| Swift | delete the tag only if nobody resolved it yet: `git push origin :refs/tags/v<version>`. Otherwise tag a fixed version. |

## Spec updates

`.github/workflows/regenerate.yml` runs every night. When Vitrin's spec changed, it regenerates, opens a PR, runs CI
on it and merges it when CI passes, with no review: generated code has no hand edits to review. A spec change that breaks a build stays an open PR.
It does not release: a release is always a tag a person pushes.

## Visibility

SPM resolves a package only from a repo its users can read, and npm signs provenance only for a public repo.
Both need this repo public.
