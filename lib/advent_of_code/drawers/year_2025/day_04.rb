# frozen_string_literal: true

# AdventOfCode::Drawers::Year2025::Day04 is responsible for visualizing the solution
# for Day 4 of Advent of Code 2025.
# It animates the movement of a marker through a grid representing levels and paper rolls.
# The drawer updates the grid and marker position based on events generated during the solving process.
class AdventOfCode::Drawers::Year2025::Day04 < AdventOfCode::Drawers::Base
  CELL_SIZE = 15
  FRAME_DURATION = 0.01 # seconds per snapshot
  STATUS_BAR_HEIGHT = 40
  BACKGROUND_COLOR = "#000000"
  STATUS_TEXT_COLOR = "#ffffff"
  PAPER_ROLL_COLOR = "#6495ed" # cornflowerblue
  EMPTY_COLOR = "#00ff00"
  MARKER_COLOR = "#ffd700"

  def draw
    grid = @data.fetch(:initial_grid)
    return if grid.empty?

    Window.set(title: "Advent of Code 2025 - Day 4", width: [grid.first.size * CELL_SIZE, 600].max,
               height: grid.size * CELL_SIZE + STATUS_BAR_HEIGHT, background: BACKGROUND_COLOR)
    @cells = draw_grid(grid)
    @marker = draw_marker(0, 0)
    @marker.remove
    @status_text = Text.new("Ready", x: 4, y: grid.size * CELL_SIZE, size: 16, color: STATUS_TEXT_COLOR)
    events = @data.fetch(:events)
    frame = 0
    last_frame = Process.clock_gettime(Process::CLOCK_MONOTONIC)
    Window.update do
      now = Process.clock_gettime(Process::CLOCK_MONOTONIC)
      next if frame >= events.size || now - last_frame < FRAME_DURATION

      update_frame(events.fetch(frame), frame + 1, events.size)
      frame += 1
      last_frame = now
    end
    Window.show
  end

  private

  def draw_grid(grid)
    grid.map.with_index do |row, row_index|
      row.map.with_index do |cell, col_index|
        Rectangle.new(x: col_index * CELL_SIZE, y: row_index * CELL_SIZE,
                      width: CELL_SIZE - 1, height: CELL_SIZE - 1,
                      color: cell == "@" ? PAPER_ROLL_COLOR : EMPTY_COLOR, z: 0)
      end
    end
  end

  def update_frame(event, frame, total)
    row, col = event.values_at(:row, :col)
    @cells.fetch(row).fetch(col).color = EMPTY_COLOR
    @marker.add if frame == 1
    @marker.x = col * CELL_SIZE
    @marker.y = row * CELL_SIZE
    @status_text.text = "Level #{event[:level]} | Position (#{row}, #{col}) | Rolls moved: #{event[:rolls_moved]} | Frame #{frame}/#{total}"
  end

  def draw_marker(row, col)
    Rectangle.new(
      x: col * CELL_SIZE, y: row * CELL_SIZE,
      width: CELL_SIZE - 1, height: CELL_SIZE - 1,
      color: MARKER_COLOR,
      z: 1
    )
  end
end
