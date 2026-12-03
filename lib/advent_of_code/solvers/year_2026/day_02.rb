# frozen_string_literal: true

# Measures robot travel around a circular sequence of colors.
class AdventOfCode::Solvers::Year2026::Day02 < AdventOfCode::Solvers::Base
  COLORS = "roygbv"

  def initialize(input)
    super
    @program = input.strip.chars
    invalid_color = @program.find { |color| !COLORS.include?(color) }
    return unless invalid_color

    raise AdventOfCode::Error, "Invalid robot instruction: #{invalid_color.inspect}"
  end

  private

  def solve_part_a
    program_distance(@program)
  end

  def solve_part_b
    remaining = @program.tally
    position = 0
    distance_total = 0

    until remaining.empty?
      instruction = remaining.keys.max_by { |color| distance_to(position, color) }
      distance = distance_to(position, instruction)
      count = remaining.delete(instruction)
      # Repeating this color costs a full lap, the longest possible next move.
      distance_total += distance + ((count - 1) * COLORS.length)
      position = (position + distance) % COLORS.length
    end

    distance_total
  end

  def program_distance(program)
    position = 0
    program.sum do |color|
      distance = distance_to(position, color)
      position = (position + distance) % COLORS.length
      distance
    end
  end

  def distance_to(position, color)
    distance = (COLORS.index(color) - position) % COLORS.length
    distance.zero? ? COLORS.length : distance
  end
end
