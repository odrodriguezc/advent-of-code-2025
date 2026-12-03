# frozen_string_literal: true

require "spec_helper"

RSpec.describe AdventOfCode::Solvers::Year2025::Day02 do
  let(:input) { AdventOfCode::Loaders::Input.load(2, year: 2025, use_fixture: true) }
  it_behaves_like "a base solver inheritance"
  it_behaves_like "a day solver", { part_a: 1_227_775_554, part_b: 4_174_379_265 }
end
