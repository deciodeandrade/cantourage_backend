module Canuk::Models
  class Order < Base
    class Item
      attr_reader :medication_id, :quantity

      def initialize(medication_id:, quantity:)
        @medication_id = medication_id
        @quantity = quantity
      end
    end

    attr_reader :prescription_id
    attr_accessor :items

    def initialize(prescription_id:, items: [])
      super()

      @prescription_id = prescription_id
      @items = items.map { Item.new(**_1) }
    end
  end
end
