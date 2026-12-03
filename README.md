# AdventOfCode

Ruby solutions for days 1 to 5 of 2025 and days 1 and 2 of 2026. Each puzzle has two parts and can optionally provide a visualization.

## Features

- **Daily Challenges**: Each day has its own class to encapsulate the logic for solving the two parts of the challenge.
- **Input Management**: Automatically loads input files for each day.
- **CLI Launcher**: Run solutions for specific days and parts directly from the command line.
- **Visualization**: Includes an optional `--visualize` flag to display graphical representations of solutions for supported days.
- **Gem Structure**: Organized as a Ruby gem for maintainability and extensibility.
- **Testing**: Includes RSpec tests for each day's solutions.

## Installation

To use this gem locally, clone the repository and install dependencies:

```bash
git clone https://github.com/odrodriguezc/advent-of-code-2025.git
cd advent-of-code-2025
bundle install
```

### Ruby2D Dependency

This project uses [Ruby2D](https://www.ruby2d.com/) for visualization. Ruby2D requires additional system libraries to work properly, especially on Linux. Follow the [official Ruby2D installation guide](https://www.ruby2d.com/learn/get-started/) for detailed instructions.

#### Linux Dependencies

On Linux, you need to install the following libraries:

```bash
sudo apt-get install libsdl2-dev libsdl2-image-dev libsdl2-mixer-dev libsdl2-ttf-dev libegl1-mesa-dev libgles2-mesa-dev libxi-dev libxrandr-dev libxinerama-dev libxcursor-dev libasound2-dev
```

After installing the required libraries, you can install the `ruby2d` gem:

```bash
gem install ruby2d
```

For other operating systems, refer to the [Ruby2D documentation](https://www.ruby2d.com/learn/get-started/).

## Usage

Run from the project root. Parts accept `1` or `2`, as well as `a` or `b`. The default year is 2025.

```bash
ruby bin/run 1 2 --fixture
ruby bin/run 1 2 --year 2026
ruby bin/run 4 2 --year 2025 --fixture --visualize
```

Personal input lives in `inputs/YEAR/day_XX.txt` and is ignored by Git. The loader also accepts existing 2025 files in `inputs/day_XX.txt`. With `--fixture`, it reads the versioned example in `spec/support/fixtures/inputs/YEAR/`. With `--visualize`, the CLI prints the answer and invokes the drawer if available.

## Development

This project is structured as a Ruby gem. To contribute or experiment with the code:

1. Clone the repository.
2. Run `bin/setup` to install dependencies.
3. Use `bin/console` for an interactive Ruby session.
4. Run tests with `rake spec`.

To install the gem locally:

```bash
bundle exec rake install
```

## Puzzle components

Under `lib/advent_of_code/`, each role owns its implementations. The runner looks up the same `year_YYYY/day_DD.rb` path in each role. For example, day 3 of 2026 uses these conventions:

| Role | File | Contract |
| --- | --- | --- |
| Solver | `solvers/year_2026/day_03.rb` | Define `AdventOfCode::Solvers::Year2026::Day03 < AdventOfCode::Solvers::Base`. Implement `solve_part_a` and `solve_part_b` using `@input`. |
| Input loader | `loaders/year_2026/day_03.rb` | Optional. Define `AdventOfCode::Loaders::Year2026::Day03.load(day, year:, use_fixture:)` to return the puzzle input. The default `Loaders::Input` reads the text file. |
| Drawer | `drawers/year_2026/day_03.rb` | Optional. Define `AdventOfCode::Drawers::Year2026::Day03 < AdventOfCode::Drawers::Base` and implement `draw` using the solver's `data`. |

Place each spec under the matching role in `spec/`, for example `spec/solvers/year_2026/day_03_spec.rb`. Put its sample input in `spec/support/fixtures/inputs/2026/day_03.txt`. Zeitwerk discovers the classes directly from their file names.

## Contributing

Bug reports and pull requests are welcome on GitHub at [https://github.com/odrodriguezc/advent-of-code-2025](https://github.com/odrodriguezc/advent-of-code-2025).

## License

This gem is available as open source under the terms of the [MIT License](https://opensource.org/licenses/MIT).

## Acknowledgments

Thanks to [Advent of Code](https://adventofcode.com/) for providing these fun and challenging problems every year!
