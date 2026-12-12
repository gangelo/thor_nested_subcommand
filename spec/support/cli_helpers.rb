# frozen_string_literal: true

module CLIHelpers
  def build_leaf(workaround: true)
    leaf = Class.new(Thor)
    leaf.include(ThorNestedSubcommand) if workaround
    leaf.define_singleton_method(:base_usage) { 'admin leaf' }
    leaf.define_singleton_method(:basename) { 'nested-cli' }
    leaf.desc 'deploy NAME', 'Deploy an application'
    leaf.method_option :token, type: :string, required: true
    leaf.define_method(:deploy) do |name|
      say "deployed:#{name}:#{options[:token]}"
    end
    leaf
  end

  def build_parent(name, child)
    Class.new(Thor) do
      desc "#{name} SUBCOMMAND", 'Manage subcommands'
      subcommand name, child
    end
  end

  def build_banner_delegate
    Class.new(Thor) do
      def self.banner(metadata, *flags)
        [metadata.ancestor_name, *flags].join('|')
      end
    end
  end

  def build_cli(leaf)
    build_parent('admin', build_parent('leaf', leaf))
  end
end
