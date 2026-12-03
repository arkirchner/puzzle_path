class GraphicalPuzzleBoard
  Area = Data.define(:number, :label, :x, :y)
  Shape = Data.define(:number, :name, :kind, :fill, :x, :y)

  AREA_WIDTH = 180
  AREA_HEIGHT = 124

  attr_reader :areas, :shapes

  def initialize(puzzle)
    @areas = puzzle.definition.fetch("areas").map.with_index do |label, index|
      Area.new(index + 1, label, 16 + (index % 3) * 196, 44 + (index / 3) * 140)
    end
    @shapes = puzzle.definition.fetch("shapes").map.with_index do |shape, index|
      Shape.new(index + 1, shape.fetch("name"), shape.fetch("kind"),
        GraphicalPuzzle::Definition::COLORS.fetch(shape.fetch("color")), 50 + index * 75, 350)
    end
  end

  def area_options
    areas.map { |area| [ area.label, area.number ] }
  end
end
