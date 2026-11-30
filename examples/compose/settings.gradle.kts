pluginManagement {
    repositories { google(); mavenCentral(); gradlePluginPortal() }
}
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories { google(); mavenCentral() }
}
rootProject.name = "compose-example"
include(":app")
includeBuild("../../android") {
    dependencySubstitution { substitute(module("sa.zid:mobile-sdks")).using(project(":")) }
}
