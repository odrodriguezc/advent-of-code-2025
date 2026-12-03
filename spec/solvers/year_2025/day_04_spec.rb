# frozen_string_literal: true

require "spec_helper"

RSpec.describe AdventOfCode::Solvers::Year2025::Day04 do
  let(:input) { AdventOfCode::Loaders::Input.load(4, year: 2025, use_fixture: true) }
  it_behaves_like "a base solver inheritance"
  it_behaves_like "a day solver", { part_a: 13, part_b: 43 }
end
