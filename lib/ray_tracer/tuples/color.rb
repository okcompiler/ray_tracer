# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module Tuples
    class Color
      include TupleMethods

      class << self
        def black
          new(0, 0, 0)
        end

        def white
          new(1, 1, 1)
        end

        def red
          new(1, 0, 0)
        end
      end

      attr_reader :red, :green, :blue

      def initialize(red, green, blue)
        @red   = red.to_f
        @green = green.to_f
        @blue  = blue.to_f
      end

      def tuple
        @tuple ||= [red, green, blue]
      end

      def +(other)
        assert_type!(obj: other, type: self.class)
        super
      end

      def -(other)
        assert_type!(obj: other, type: self.class)
        super
      end

      def *(other)
        return super unless other.is_a?(self.class)

        self.class.new(*multiply_point(other))
      end

      private

      def multiply_point(other)
        tuple.zip(other.tuple).map { it.reduce(:*) }
      end
    end
  end
end
