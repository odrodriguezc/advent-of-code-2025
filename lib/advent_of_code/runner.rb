# frozen_string_literal: true

module AdventOfCode
  # Coordinates input, solution and optional visualization for one puzzle.
  class Runner
    attr_reader :year, :day, :part, :result, :drawer

    def initialize(day:, part:, year: DEFAULT_YEAR, use_fixture: false, visualize: false)
      @year = year
      @day = day
      @part = part
      @use_fixture = use_fixture
      @visualize = visualize
    end

    def run
      solver_class = component(Solvers)
      raise Error, "No solver for year #{year}, day #{day}." unless solver_class

      loader = component(Loaders) || Loaders::Input
      input = loader.load(day, year: year, use_fixture: @use_fixture)
      solver = solver_class.new(input)
      @result = solver.solve(part: part)
      @drawer = component(Drawers)&.new(solver) if @visualize
      @result
    end

    private

    def component(namespace)
      return unless day.is_a?(Integer) && day.positive? && year.to_s.match?(/\A[0-9]{4}\z/)

      path = format("Year%d::Day%02d", year, day)
      namespace.const_get(path, false) if namespace.const_defined?(path, false)
    end
  end
end
