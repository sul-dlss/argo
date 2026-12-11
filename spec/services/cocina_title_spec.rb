# frozen_string_literal: true

require 'rails_helper'

RSpec.describe CocinaTitle do
  describe '.build' do
    subject(:title) { described_class.build(cocina_object) }

    context 'with a basic title' do
      let(:cocina_object) { build(:dro, title: 'Gaudy night') }

      it { is_expected.to eq 'Gaudy night' }
    end

    context 'with an open bracket as nonsorting characters' do
      # See mb127bq5886
      let(:structured_value) do
        [
          { value: '[', type: 'nonsorting characters' },
          { value: 'Brunton Compass].', type: 'main title' }
        ]
      end
      let(:cocina_object) do
        dro = build(:dro)
        dro.new(description: dro.description.to_h.merge(title: [{ structuredValue: structured_value }]))
      end

      it 'does not add a space after the bracket' do
        expect(title).to eq '[Brunton Compass]'
      end
    end

    context 'with only a uniform title' do
      let(:cocina_object) do
        dro = build(:dro)
        dro.new(description: dro.description.to_h.merge(title: [{ value: 'Bible. English', type: 'uniform' }]))
      end

      it 'falls back to the first title' do
        expect(title).to eq 'Bible. English'
      end
    end

    context 'with an admin policy' do
      let(:cocina_object) { build(:admin_policy, title: 'My APO') }

      it { is_expected.to eq 'My APO' }
    end
  end
end
