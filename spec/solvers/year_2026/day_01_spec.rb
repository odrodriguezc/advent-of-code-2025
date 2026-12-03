# frozen_string_literal: true

RSpec.describe AdventOfCode::Solvers::Year2026::Day01 do
  let(:input) { AdventOfCode::Loaders::Input.load(1, year: 2026, use_fixture: true) }

  it_behaves_like "a day solver", { part_a: 186_276, part_b: 193_050 }

  describe "#solve" do
    it "multiplies the identifiers with the three highest and lowest frequencies" do
      solver = described_class.new("4\n4\n2\n9\n9\n9\n3\n3\n5\n")

      expect(solver.solve(part: 1)).to eq(108)
      expect(solver.solve(part: 2)).to eq(30)
    end

    it "reports malformed identifiers with their line number" do
      expect { described_class.new("12\nnot-an-id\n") }
        .to raise_error(AdventOfCode::Error, "Invalid identifier on line 2: \"not-an-id\\n\"")
    end
  end
end
