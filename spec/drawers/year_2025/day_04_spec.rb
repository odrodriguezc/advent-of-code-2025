# frozen_string_literal: true

RSpec.describe AdventOfCode::Drawers::Year2025::Day04 do
  it "animates the coordinate events emitted by the solver" do
    solver = AdventOfCode::Solvers::Year2025::Day04.new(".@")
    solver.solve(part: 1)
    cell = double("cell", color: nil)
    marker = double("marker", remove: nil, add: nil, x: nil, y: nil)
    label = double("status")
    allow(Window).to receive(:set)
    allow(Window).to receive(:update) { |&frame| frame.call }
    expect(Window).to receive(:show)
    allow(Rectangle).to receive(:new).and_return(double("empty cell"), cell, marker)
    allow(Text).to receive(:new).and_return(label)
    allow(Process).to receive(:clock_gettime).and_call_original
    allow(Process).to receive(:clock_gettime).with(Process::CLOCK_MONOTONIC).and_return(0, 1)
    expect(cell).to receive(:color=).with(described_class::EMPTY_COLOR)
    expect(marker).to receive(:x=).with(described_class::CELL_SIZE)
    expect(marker).to receive(:y=).with(0)
    expect(label).to receive(:text=).with(%r{Position \(0, 1\).*Frame 1/1})

    described_class.new(solver).draw
  end
end
