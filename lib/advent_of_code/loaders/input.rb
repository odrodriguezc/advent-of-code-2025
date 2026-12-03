# frozen_string_literal: true

module AdventOfCode
  module Loaders
    # Loads puzzle input files organized by year.
    #
    # This class provides a utility method to read input data from text files
    # stored in a year-specific directory. Each day's input is expected to be
    # in a file named "day_XX.txt" where XX is the zero-padded day number.
    #
    # @example Loading input for day 1
    #   AdventOfCode::Loaders::Input.load(1, year: 2025)
    #   # => Contents of inputs/2025/day_01.txt
    #
    # @example Loading input for day 25
    #   AdventOfCode::Loaders::Input.load(25, year: 2025)
    #   # => Contents of inputs/2025/day_25.txt
    class Input
      def self.load(day, year: DEFAULT_YEAR, use_fixture: false)
        base_dir = if use_fixture
                     File.join(AdventOfCode::PROJECT_ROOT, "spec/support/fixtures/inputs")
                   else
                     File.join(AdventOfCode::PROJECT_ROOT, "inputs")
                   end

        input_file = File.join(base_dir, Integer(year).to_s, format("day_%02d.txt", day))
        legacy_input_file = File.join(base_dir, format("day_%02d.txt", day))
        input_file = legacy_input_file if year == DEFAULT_YEAR && !File.exist?(input_file) && File.exist?(legacy_input_file)
        raise AdventOfCode::Error, "Input file not found: #{input_file}" unless File.exist?(input_file)

        File.read(input_file)
      end
    end
  end
end
