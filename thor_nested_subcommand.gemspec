# frozen_string_literal: true

require_relative 'lib/thor_nested_subcommand/version'

Gem::Specification.new do |spec|
  spec.name = 'thor_nested_subcommand'
  spec.version = ThorNestedSubcommand::VERSION
  spec.authors      = ['Gene M. Angelo, Jr.']
  spec.email        = ['public.gma@gmail.com']

  spec.summary      = 'A workaround for the Thor gem bug that displays nested subcommand help incorrectly.'
  spec.description  = <<-DESC
    `ThorNestedSubcommand` is a Ruby gem that provides a workaround for the
    Thor gem (https://rubygems.org/gems/thor) bug that displays nested subcommand
    help incorrectly. Simply include the `ThorNestedSubcommand` module in your Thor
    nested subcommand, and provide a simple class method to return what Thor help
    should be displaying, and that's it.
  DESC
  spec.homepage = 'https://github.com/gangelo/thor_nested_subcommand'
  spec.license = 'MIT'
  spec.required_ruby_version = Gem::Requirement.new('>= 3.3', '< 4.1')
  spec.metadata['source_code_uri'] = spec.homepage
  spec.metadata['changelog_uri'] = "#{spec.homepage}/blob/main/CHANGELOG.md"
  spec.metadata['bug_tracker_uri'] = "#{spec.homepage}/issues"
  spec.metadata['rubygems_mfa_required'] = 'true'
  spec.files = Dir['lib/**/*.rb', 'sig/**/*.rbs', 'README.md', 'CHANGELOG.md', 'LICENSE.txt', 'CODE_OF_CONDUCT.md'].sort
  spec.require_paths = ['lib']
  spec.add_dependency 'thor', '~> 1.5'

  spec.post_install_message = <<~POST_INSTALL
    Thank you for installing thor_nested_subcommand.

    View the thor_nested_subcommand README.md here: https://github.com/gangelo/thor_nested_subcommand
    View the thor_nested_subcommand CHANGELOG.md: https://github.com/gangelo/thor_nested_subcommand/blob/main/CHANGELOG.md

             **
            ****
           *******
          **********
    ***********************
       *****************
         *************
        ******* *******
       *****       *****
      ***             ***
     **                 **

    Using thor_nested_subcommand? thor_nested_subcommand is made available free of charge. Please consider giving thor_nested_subcommand a STAR on GitHub as well as sharing thor_nested_subcommand with your fellow developers on social media.

    Knowing that thor_nested_subcommand is being used and appreciated is a great motivator to continue developing and improving thor_nested_subcommand.

    >>> Star it on github: https://github.com/gangelo/thor_nested_subcommand
    >>> Share on social media: https://rubygems.org/gems/thor_nested_subcommand

    Thank you!

    <3 Gene
  POST_INSTALL
end
