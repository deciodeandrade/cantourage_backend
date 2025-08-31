require "forwardable"

module Canuk
  module Repositories
    class Base
      extend Forwardable

      def_delegators :@entries, :count, :clear
      def_delegator :@entries, :fetch, :find

      def initialize
        @entries = {}
      end

      def create(item)
        entries[item.id] = item
      end

      def update(id, value)
        find(id)

        entries[id] = value
      end

      private

      attr_reader :entries
    end
  end
end
