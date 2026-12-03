# frozen_string_literal: true

require_relative "advent_of_code/version"
require "zeitwerk"

loader = Zeitwerk::Loader.for_gem
loader.setup

module AdventOfCode
  DEFAULT_YEAR = 2025
  PROJECT_ROOT = File.expand_path("..", __dir__)
  class Error < StandardError; end
end
