class GraphicalPuzzle::Definition
  KINDS = %w[circle square triangle].freeze
  COLORS = {
    "red" => "#c62828", "blue" => "#1565c0", "green" => "#2e7d32",
    "orange" => "#a94700", "purple" => "#7b1fa2", "yellow" => "#d5a900"
  }.freeze
  MAX_ITEMS = 6
  LABEL_LENGTH = 24
  TITLE_LENGTH = 80

  def initialize(data)
    @data = data
  end

  def valid?
    return false unless exact_keys?(@data, %w[title areas shapes])

    text?(@data["title"], TITLE_LENGTH) && valid_areas? && valid_shapes?
  end

  private

  def valid_areas?
    areas = @data["areas"]
    list?(areas) && areas.all? { |label| text?(label, LABEL_LENGTH) } && areas.uniq == areas
  end

  def valid_shapes?
    shapes = @data["shapes"]
    list?(shapes) && shapes.all? { |shape| valid_shape?(shape) } &&
      shapes.pluck("name").uniq.size == shapes.size
  end

  def valid_shape?(shape)
    exact_keys?(shape, %w[name kind color area]) &&
      text?(shape["name"], LABEL_LENGTH) && KINDS.include?(shape["kind"]) &&
      COLORS.key?(shape["color"]) && shape["area"].is_a?(Integer) &&
      shape["area"].between?(1, @data["areas"].size)
  end

  def exact_keys?(object, keys)
    object.is_a?(Hash) && object.size == keys.size && keys.all? { |key| object.key?(key) }
  end

  def list?(value)
    value.is_a?(Array) && value.size.between?(1, MAX_ITEMS)
  end

  def text?(value, limit)
    value.is_a?(String) && value.size <= limit && value.present? && !value.match?(/[<>[:cntrl:]]/)
  end
end
