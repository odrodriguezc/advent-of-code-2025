# frozen_string_literal: true

RSpec.describe AdventOfCode::Runner do
  it "solves with the default year and exposes the result" do
    runner = described_class.new(day: 1, part: 2, use_fixture: true)

    expect(runner.run).to eq(6)
    expect(runner).to have_attributes(year: 2025, day: 1, part: 2, result: 6, drawer: nil)
  end

  it "finds the drawer for the selected puzzle" do
    runner = described_class.new(day: 1, part: 1, use_fixture: true, visualize: true)
    runner.run

    expect(runner.drawer).to be_a(AdventOfCode::Drawers::Year2025::Day01)
  end

  it "runs the same day in another year without borrowing its drawer" do
    runner = described_class.new(year: 2026, day: 1, part: 2, use_fixture: true, visualize: true)

    expect(runner.run).to eq(193_050)
    expect(runner.drawer).to be_nil
  end

  it "prefers the puzzle's input loader when one is defined" do
    loader = Class.new(AdventOfCode::Loaders::Input)
    stub_const("AdventOfCode::Loaders::Year2026::Day01", loader)
    expect(loader).to receive(:load).with(1, year: 2026, use_fixture: true).and_return("42")

    expect(described_class.new(year: 2026, day: 1, part: 1, use_fixture: true).run).to eq(42)
  end

  it "reports a missing solver for the selected year and day" do
    expect { described_class.new(year: 2026, day: 3, part: 1).run }
      .to raise_error(AdventOfCode::Error, /2026, day 3/)
  end
end
