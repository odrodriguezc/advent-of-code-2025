# frozen_string_literal: true

require "spec_helper"

RSpec.describe AdventOfCode::Solvers::Year2025::Day01 do
  let(:input) { AdventOfCode::Loaders::Input.load(1, year: 2025, use_fixture: true) }
  it_behaves_like "a base solver inheritance"
  it_behaves_like "a day solver", { part_a: 3, part_b: 6 }
end
