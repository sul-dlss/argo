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

  # Titles only need the description, plus identification for a digital serial's FOLIO part label
  # (AdminPolicies have no identification).
  def self.cocina_display_record(cocina_object)
    cocina_hash = { description: cocina_object.description.to_h }
    cocina_hash[:identification] = cocina_object.identification.to_h if cocina_object.respond_to?(:identification)
    CocinaDisplay::CocinaRecord.new(cocina_hash.with_indifferent_access)
  end
  private_class_method :cocina_display_record
end
