# frozen_string_literal: true

require_relative '../support/cli_helpers'

RSpec.describe ThorNestedSubcommand::ClassMethods do
  include CLIHelpers

  let(:leaf) { build_leaf }
  let(:cli) { build_cli(leaf) }
  let(:command) do
    cli
    leaf.all_commands.fetch('deploy')
  end

  it 'retains local usage metadata for Thor to format' do
    expect(command.usage).to eq('deploy NAME')
  end

  it 'keeps required method options in the full nested banner' do
    expect(leaf.send(:banner, command)).to eq('nested-cli admin leaf deploy NAME --token=TOKEN')
  end

  it 'keeps class arguments in the full nested banner' do
    leaf.argument :profile

    expect(leaf.send(:banner, command)).to include('admin leaf deploy PROFILE NAME --token=TOKEN')
  end

  it 'formats every alternative usage with the executable and complete path' do
    leaf.desc ['deploy NAME', 'deploy --all'], 'Deploy an application', for: :deploy

    expect(leaf.send(:banner, command).lines.map(&:chomp)).to eq([
      'nested-cli admin leaf deploy NAME --token=TOKEN',
      'nested-cli admin leaf deploy --all --token=TOKEN'
    ])
  end

  it 'preserves existing usage when desc updates only a description' do
    leaf.desc nil, 'Updated description', for: :deploy

    expect(command.usage).to eq('deploy NAME')
  end

  it 'keeps replacement usage metadata local when desc updates a command' do
    leaf.desc 'deploy APPLICATION', 'Updated description', for: :deploy

    expect(command.usage).to eq('deploy APPLICATION')
  end

  it 'leaves shared command metadata unchanged while rendering help repeatedly' do
    original = [command.usage, command.ancestor_name, command.options.dup]
    2.times { leaf.send(:banner, command) }

    expect([command.usage, command.ancestor_name, command.options]).to eq(original)
  end

  it 'renders frozen command metadata without modifying it' do
    command.freeze

    expect(leaf.send(:banner, command)).to eq('nested-cli admin leaf deploy NAME --token=TOKEN')
  end

  it 'uses the current base_usage rather than a path captured during declaration' do
    leaf.define_singleton_method(:base_usage) { 'tools tasks' }

    expect(leaf.send(:banner, command)).to eq('nested-cli tools tasks deploy NAME --token=TOKEN')
  end

  it 'allows subclasses to provide a different path for inherited commands' do
    subclass = Class.new(leaf)
    subclass.define_singleton_method(:base_usage) { 'other leaf' }

    expect(subclass.send(:banner, command)).to eq('nested-cli other leaf deploy NAME --token=TOKEN')
  end

  it 'reports a missing base_usage implementation clearly' do
    missing = Class.new(Thor) { include ThorNestedSubcommand }

    expect { missing.send(:banner, missing.all_commands.fetch('help')) }
      .to raise_error(NotImplementedError, /base_usage/)
  end

  it 'forwards banner arguments to the next implementation' do
    child = Class.new(build_banner_delegate) { include ThorNestedSubcommand }
    child.define_singleton_method(:base_usage) { 'admin leaf' }

    expect(child.send(:banner, command, :custom_namespace, true)).to eq('admin leaf|custom_namespace|true')
  end

  it 'shows complete paths when reached through a parent help command' do
    expect { cli.start(%w[admin help leaf]) }
      .to output(include('nested-cli admin leaf help [COMMAND]', 'nested-cli admin leaf deploy NAME --token=TOKEN')).to_stdout
  end

  it 'shows complete usage for an individual nested command' do
    expect { cli.start(%w[admin leaf help deploy]) }
      .to output(include('Usage:', 'nested-cli admin leaf deploy NAME --token=TOKEN')).to_stdout
  end

  %w[--help -h].each do |flag|
    it "supports nested group help through #{flag}" do
      expect { cli.start(['admin', 'leaf', flag]) }
        .to output(include('nested-cli admin leaf deploy NAME --token=TOKEN')).to_stdout
    end
  end

  it 'dispatches nested commands with their positional arguments and options' do
    expect { cli.start(%w[admin leaf deploy demo --token demo-token]) }
      .to output("deployed:demo:demo-token\n").to_stdout
  end

  it 'preserves Thor command aliases' do
    leaf.map %w[publish] => :deploy

    expect { cli.start(%w[admin leaf publish demo --token demo-token]) }
      .to output("deployed:demo:demo-token\n").to_stdout
  end

  it 'keeps hidden commands out of help output' do
    leaf.desc 'internal', 'Internal task', hide: true
    leaf.define_method(:internal) { say 'internal' }

    expect { cli.start(%w[admin help leaf]) }.not_to output(/Internal task/).to_stdout
  end

  it 'does not modify the process argument array', :aggregate_failures do
    original = ARGV.dup
    expect { cli.start(%w[admin leaf deploy demo --token demo-token]) }
      .to output("deployed:demo:demo-token\n").to_stdout

    expect(ARGV).to eq(original)
  end
end
