# frozen_string_literal: true

RSpec.describe AdventOfCode::Solvers::Year2026::Day02 do
  let(:input) { AdventOfCode::Loaders::Input.load(2, year: 2026, use_fixture: true) }

  it_behaves_like "a day solver", { part_a: 39_749, part_b: 238_459 }

  describe "#solve" do
    it "calculates the original and greedily reordered program distances" do
      solver = described_class.new("roygbv")

      expect(solver.solve(part: 1)).to eq(11)
      expect(solver.solve(part: 2)).to eq(31)
    end

    it "handles repeated instructions without repeatedly scanning the remaining program" do
      solver = described_class.new("r" * 40_000)

      expect(solver.solve(part: 2)).to eq(240_000)
    end

    it "rejects instructions outside the six-color sequence" do
      expect { described_class.new("r?y") }
        .to raise_error(AdventOfCode::Error, 'Invalid robot instruction: "?"')
    end
  end
end
