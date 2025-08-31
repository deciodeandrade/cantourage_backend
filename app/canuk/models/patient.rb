module Canuk::Models
  class Patient < Base
    attr_accessor :name

    def initialize(name:)
      super()

      @name = name
    end
  end
end
