# frozen_string_literal: true

require 'thor'
require_relative 'thor_nested_subcommand/version'

# Corrects nested Thor help paths while preserving Thor's command formatting.
module ThorNestedSubcommand
  class << self
    # Adds the path configuration and banner override to a Thor subclass.
    # @param base [Class<Thor>] the nested command class
    # @return [Class<Thor>] the extended class
    def included(base)
      base.extend ClassMethods
    end
  end

  # Class methods installed on the nested Thor subclass.
  module ClassMethods
    # Override this with the full parent command path, excluding the executable.
    # @return [String] the path, for example 'admin projects'
    # @raise [NotImplementedError] when the including class has not provided a path
    def base_usage
      raise NotImplementedError, 'Define .base_usage with the full parent command path'
    end

    # Supplies the complete path without mutating shared command metadata.
    # Other banner arguments are forwarded to Thor unchanged.
    # @param command [Thor::Command] the command to format
    # @return [String] Thor's fully formatted usage banner
    def banner(command, ...)
      nested_command = command.dup
      nested_command.ancestor_name = base_usage
      super(nested_command, ...)
    end
  end
end
