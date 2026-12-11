# frozen_string_literal: true

# Builds the display title for a cocina object with Cocina Display, matching the title DSA indexes:
# the primary title, or else the first title (e.g., when the only title is uniform).
class CocinaTitle
  # @param cocina_object [Cocina::Models::DRO, Cocina::Models::Collection, Cocina::Models::AdminPolicy]
  # @return [String, nil] the display title, or nil if the object has no title
  def self.build(cocina_object)
    record = cocina_display_record(cocina_object)
    (record.primary_title || record.all_titles.first)&.display_title.presence
  end

  # Skips structural, since converting its files to a hash can be most of the work for an object with many files.
  def self.cocina_display_record(cocina_object)
    cocina_hash = cocina_object.attributes.except(:structural)
                               .transform_values { |value| value.is_a?(Dry::Struct) ? value.to_h : value }
    CocinaDisplay::CocinaRecord.new(cocina_hash.with_indifferent_access)
  end
  private_class_method :cocina_display_record
end
