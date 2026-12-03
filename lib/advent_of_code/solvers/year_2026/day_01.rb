# frozen_string_literal: true

# Ranks container identifiers by frequency.
class AdventOfCode::Solvers::Year2026::Day01 < AdventOfCode::Solvers::Base
  def initialize(input)
    super
    @ranked_identifiers = rank_identifiers
  end

  private

  def solve_part_a
    @ranked_identifiers.first(3).map(&:first).reduce(1, :*)
  end

  def solve_part_b
    @ranked_identifiers.last(3).map(&:first).reduce(1, :*)
  end

  def rank_identifiers
    counts = Hash.new(0)
    @input.each_line.with_index do |line, index|
      identifier = Integer(line, 10)
      counts[identifier] += 1
    rescue ArgumentError
      raise AdventOfCode::Error, "Invalid identifier on line #{index + 1}: #{line.inspect}"
    end

    counts.sort_by { |_identifier, count| -count }
  end
end
