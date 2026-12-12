[![Ruby](https://github.com/gangelo/thor_nested_subcommand/actions/workflows/ruby.yml/badge.svg)](https://github.com/gangelo/thor_nested_subcommand/actions/workflows/ruby.yml)
[![Gem Version](https://badge.fury.io/rb/thor_nested_subcommand.svg)](https://badge.fury.io/rb/thor_nested_subcommand)
[![Documentation](https://img.shields.io/badge/docs-rdoc.info-blue.svg)](https://www.rubydoc.info/gems/thor_nested_subcommand/)
[![License](https://img.shields.io/badge/license-MIT-yellowgreen.svg)](#license)

# ThorNestedSubcommand

Show complete parent command paths in nested Thor help. Include
`ThorNestedSubcommand` in the nested command class and define its `.base_usage`
class method with the full parent path, excluding the executable and command name.

## Compatibility

Version 2.0 supports CRuby 3.3, 3.4, and 4.0 and requires Thor >= 1.5 and < 2.0.
Compatibility is tested with [Thor 1.5.0](https://rubygems.org/gems/thor/versions/1.5.0).
Local development uses Ruby 4.0.10; CI tests each supported Ruby series on current
Linux, macOS, and Windows runners.

Upgrading from 1.x requires upgrading Ruby and any application constraint that pins
an older Thor. Thor is now an explicit runtime dependency and is loaded by this gem.
Commands retain their local `usage` metadata: for example, `deploy NAME` stays
`deploy NAME`. The complete path is added during help rendering.

## Installation

Add `gem 'thor_nested_subcommand', '~> 2.0'` to your Gemfile and run `bundle install`,
or run `gem install thor_nested_subcommand`.

## Usage

1. **Include the module in the nested Thor class.**
   - Include `ThorNestedSubcommand` and define the class method `.base_usage`.
   - Return the parent path, such as `admin projects`; use `.base_usage`, not `.base_name`.
2. **Register children before their parents.**
   - Define the leaf class before the class that registers it with `subcommand`.
   - Keep local command declarations such as `desc 'deploy NAME', ...` unchanged.
3. **Start the root command.**
   - Invoke the root class with the actual argument array.
   - Expect nested help to include the executable, full parent path, arguments, and required options.

Save the following as `command` and run it with Ruby:

```ruby
require 'thor_nested_subcommand'

class ProjectCommands < Thor
  include ThorNestedSubcommand

  def self.base_usage
    'admin projects'
  end

  desc 'deploy NAME', 'Deploy an application'
  method_option :environment, type: :string, required: true
  def deploy(name)
    say "Deployed #{name} to #{options[:environment]}"
  end
end

class AdminCommands < Thor
  desc 'projects SUBCOMMAND', 'Manage projects'
  subcommand :projects, ProjectCommands
end

class Command < Thor
  desc 'admin SUBCOMMAND', 'Administration commands'
  subcommand :admin, AdminCommands

  def self.exit_on_failure?
    true
  end
end

Command.start(ARGV)
```

Display nested group help or help for one command:

```shell
ruby command admin help projects
ruby command admin projects help deploy
ruby command admin projects --help
ruby command admin projects -h
```

The relevant usage lines include:

```text
command admin projects deploy NAME --environment=ENVIRONMENT
command admin projects help [COMMAND]
command admin projects tree
```

Invoke the command normally:

```shell
ruby command admin projects deploy demo --environment staging
# Deployed demo to staging
```

### Formatting and scope

The module supplies the complete ancestor path to a temporary copy of the command
and delegates rendering to Thor. Thor continues to handle required options, class
arguments, alternative usage arrays, descriptions, hidden commands, and aliases.
The original command metadata is preserved, including when it is frozen or shared.
Additional arguments passed to `.banner` are forwarded unchanged.

Configure the full parent path for the class's registration context. The module
uses the `.base_usage` value supplied by your application; it does not discover a
command hierarchy. A subclass can override the path for inherited commands.
Missing `.base_usage` raises `NotImplementedError` when help is rendered.

This extension adjusts help banners. Command parsing, dispatch, option validation,
and exit behavior remain Thor's responsibility. It modifies the classes that
include the module and leaves other Thor classes alone.

## Development

1. **Set up Ruby and dependencies.**
   - Select the version in `.ruby-version` and run `bin/setup`.
   - Expect Bundler to install Thor and the development/test tools.
2. **Run the behavioral and code-quality gates.**
   - Run `bundle exec rake`, `bundle exec reek lib`, and `bundle exec bundle-audit check --update`.
   - Expect the real nested-command tests, RuboCop, code-smell analysis, and dependency audit to pass.
3. **Check public documentation and signatures.**
   - Run `bundle exec yard doc --no-output --no-save` and `bundle exec rbs parse sig/thor_nested_subcommand.rbs`.
   - Execute the README example and verify help, dispatch, and failure exit status.
4. **Inspect the built package.**
   - Run `gem build thor_nested_subcommand.gemspec`, then `ruby script/check_package.rb thor_nested_subcommand-VERSION.gem`, replacing `VERSION` with the library version.
   - Expect only library files, signatures, README, changelog, license, and code of conduct in the archive.

Use `bin/console` for an interactive prompt. CI runs the Ruby/platform matrix and
advisory, code-smell, documentation, signature, and package checks.

## Releasing

1. **Prepare the reviewed version.**
   - Update the library version, changelog, compatibility information, and examples on a feature branch; complete the quality gates.
   - Obtain the maintainer's explicit approval to merge and require green destination CI.
2. **Inspect the release archive.**
   - Build from the reviewed commit and test an isolated installation with its declared Thor dependency.
   - Verify the gem version, Ruby/Thor requirements, package contents, and actual CLI behavior.
3. **Publish and tag with approval.**
   - Obtain explicit publication approval, push an annotated `vVERSION` tag at the reviewed green commit, and publish the inspected archive with `gem push thor_nested_subcommand-VERSION.gem`.
   - Verify the tag target, published version, checksum, and a fresh installation.
4. **Record and close out the release.**
   - Record the release date, commit SHA, tag, and verified package checksum in the changelog through a reviewed documentation update.
   - After merge verification and green CI, retire obsolete feature branches and return the local checkout to `main`.

## Contributing

Bug reports and pull requests are welcome at
[gangelo/thor_nested_subcommand](https://github.com/gangelo/thor_nested_subcommand).
Follow the [code of conduct](CODE_OF_CONDUCT.md).

## License

Released under the [MIT License](LICENSE.txt).
