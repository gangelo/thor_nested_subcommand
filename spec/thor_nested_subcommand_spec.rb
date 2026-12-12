# frozen_string_literal: true

require_relative 'support/cli_helpers'

RSpec.describe ThorNestedSubcommand do
  include CLIHelpers

  it 'has a version number' do
    expect(described_class::VERSION).not_to be_nil
  end

  it 'demonstrates the incomplete parent path in unmodified Thor' do
    leaf = build_leaf(workaround: false)
    cli = build_cli(leaf)

    expect { cli.start(%w[admin help leaf]) }.not_to output(/admin leaf deploy/).to_stdout
  end

  it 'shows the complete parent path for nested help and commands' do
    cli = build_cli(build_leaf)

    expect { cli.start(%w[admin help leaf]) }
      .to output(include('nested-cli admin leaf help [COMMAND]', 'nested-cli admin leaf deploy')).to_stdout
  end
end
