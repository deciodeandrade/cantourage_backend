module Canuk::Models
  class Prescription < Base
    class Item
      attr_reader :medication_id, :quantity

      def initialize(medication_id:, quantity:)
        @medication_id = medication_id
        @quantity = quantity
      end
    end

    attr_reader :patient_id
    attr_accessor :items

    def initialize(patient_id:, items: [])
      super()

      @patient_id = patient_id
      @items = items.map { Item.new(**_1) }
    end
  end
end
