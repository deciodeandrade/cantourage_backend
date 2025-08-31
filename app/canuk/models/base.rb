require "securerandom"

module Canuk::Models
  class Base
    attr_reader :id

    def initialize
      @id = SecureRandom.hex
    end
  end
end
