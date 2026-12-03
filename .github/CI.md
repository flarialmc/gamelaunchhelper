# Continuous integration

The release workflow runs in GitHub Actions on Windows with the MSYS2 UCRT64 compiler. It builds with `Build.cmd` and publishes to the CDN after the release guard passes. Keep smoke tests separate from release publishing so pull requests can use a read-only token.
