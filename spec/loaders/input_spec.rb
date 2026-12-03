# frozen_string_literal: true

RSpec.describe AdventOfCode::Loaders::Input do
  it "loads the example input for the requested year and day" do
    expect(described_class.load(1, year: 2025, use_fixture: true).lines.first.chomp).to eq("L68")
    expect(described_class.load(1, year: 2026, use_fixture: true).lines.first.chomp).to eq("57")
  end

  it "identifies the missing file" do
    expect { described_class.load(3, year: 2026, use_fixture: true) }
      .to raise_error(AdventOfCode::Error, %r{2026/day_03.txt})
  end
end
