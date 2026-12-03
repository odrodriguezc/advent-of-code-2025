# frozen_string_literal: true

require_relative "lib/advent_of_code/version"

Gem::Specification.new do |spec|
  spec.name = "advent_of_code"
  spec.version = AdventOfCode::VERSION
  spec.authors = ["odrc"]
  spec.email = ["odrodriguezc@gmail.com"]

  spec.summary = "Ruby solutions and visualizations for Advent of Code."
  spec.homepage = "https://github.com/odrodriguezc/advent-of-code-2025"
  spec.license = "MIT"
  spec.required_ruby_version = ">= 3.2.0"

  spec.files = Dir["lib/**/*.rb", "sig/**/*.rbs", "README.md", "LICENSE.txt", "CHANGELOG.md"]
  spec.require_paths = ["lib"]
  spec.add_dependency "zeitwerk", "~> 2.7"
end
