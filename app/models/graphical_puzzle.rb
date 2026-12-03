class GraphicalPuzzle < ApplicationRecord
  scope :drafts, -> { where(published_at: nil) }
  scope :published, -> { where.not(published_at: nil) }

  validate :validate_definition

  def title
    definition&.fetch("title", nil)
  end

  def previewable?
    Definition.new(definition).valid?
  end

  def correct_arrangement?(arrangement)
    definition.fetch("shapes").map { |shape| shape.fetch("area").to_s } == arrangement
  end

  def revise(definition:)
    update_draft(definition: definition)
  end

  def publish(definition:)
    update_draft(definition: definition, published_at: Time.current)
  end

  private

  def update_draft(attributes)
    with_lock do
      if published_at?
        errors.add(:base, "This puzzle has already been published.")
        false
      else
        update(attributes)
      end
    end
  end

  def validate_definition
    return if previewable?

    errors.add(:base, "Enter a plain-text title, distinct drop-area and shape names, and a valid area for every shape.")
  end
end
