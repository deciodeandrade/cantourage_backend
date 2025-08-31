module Canuk::Operations
  module Prescription
    class Issue
      def initialize
        @rxs = Canuk::Repositories[:prescriptions]
        @orders = Canuk::Repositories[:orders]
      end

      def call(patient_id:, items: [])
        rx = Canuk::Models::Prescription.new(patient_id:, items:)
        order = Canuk::Models::Order.new(prescription_id: rx.id, items:)

        @rxs.create(rx)
        @orders.create(order)
      end
    end
  end
end
