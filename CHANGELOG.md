## [2.0.0] - 2026-12-12

Release

- Published [thor_nested_subcommand 2.0.0](https://rubygems.org/gems/thor_nested_subcommand/versions/2.0.0).
- Tagged [v2.0.0](https://github.com/gangelo/thor_nested_subcommand/tree/v2.0.0) at commit
  [e43d5ea60b508604f73f09c7e6b5f2abe1febcc4](https://github.com/gangelo/thor_nested_subcommand/commit/e43d5ea60b508604f73f09c7e6b5f2abe1febcc4).
- Verified package SHA-256: `5a032e8e972f3e3dea308028e224684364052e5a351ff1916ece09fc3b3c6525`.

Breaking changes

- Require Ruby >= 3.3 and < 4.1 and Thor >= 1.5 and < 2.0.
- Keep command usage metadata local instead of adding parent paths during `desc`.
  Full paths are supplied during banner rendering.

Fixes

- Delegate to Thor's formatter so required options, class arguments, and alternative
  usage arrays retain their full nested paths.
- Preserve command metadata and support rendering frozen commands.
- Honor description-only updates, inherited path overrides, and forwarded banner arguments.
- Correct the README's `.base_usage` name and define example classes in dependency order.
- Stop clearing the process argument array in the test suite.
- Load Bundler before runtime dependencies in the development console.

Changes

- Test compatibility with Thor 1.5.0 and declare Thor as an installed runtime dependency.
- Develop on Ruby 4.0.10 and test Ruby 3.3, 3.4, and 4.0 on Linux, macOS, and Windows.
- Refresh development dependencies, address dependency advisories, and remove SimpleCov.
- Add advisory auditing, code-smell analysis, API documentation/signature validation,
  and explicit package checks to CI.
- Package only the library, signatures, and public documentation; remove ignored
  scratch/editor files from version control while keeping local copies.
- Document compatibility, real CLI usage, formatter scope, development checks, and
  the approved review/release/tagging procedure.

## [1.0.9] - 2024-08-03

Changes

- Update ruby gems.
- Patch rexml security vulnerability.

## [1.0.8] - 2024-02-18

Changes

- Update ruby gems.

## [1.0.7] - 2024-01-17

Changes

- Update ruby gems.

## [1.0.6] - 2024-01-07

Changes

-- Relax ruby version requirement to ['>= 3.0.1', '< 4.0']
- Update ruby gems.

## [1.0.5] - 2023-12-27

Changes

- Update ruby gems (including thor version).
- Refactor specs for use with `bundle exec rake` to be used with github actions.

## [1.0.4] - 2023-12-02

Changes

- Update rubocop version.

## [1.0.3] - 2023-12-02

Changes

- Update Ruby gems.

## [1.0.2] - 2023-11-01

Changes

- Update Ruby gems.

## [1.0.1] - 2022-08-17

Changes

- Update Ruby gems.
- Fix rubocop errors.

## [1.0.0] - 2022-10-06

Initial release
