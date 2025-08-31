module Canuk::Models
  class Medication < Base
    attr_accessor :name, :price

    def initialize(name:, price:)
      super()

      @name = name
      @price = price
    end
  end
end
