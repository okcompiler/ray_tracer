# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module NewTuples
    class Color
      include TupleMethods

      attr_reader :red, :green, :blue

      def initialize(red, green, blue)
        @red = red.to_f
        @green = green.to_f
        @blue = blue.to_f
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

        self.class.new(
          red - other.red,
          green - other.green,
          blue - other.blue
        )
      end

      def *(other)
        case other
        when self.class
          self.class.new(*multiply_point(other))
        when Numeric
          self.class.new(*multiply_scalar(other.to_f))
        else
          raise TypeError, "Cannot multiply #{self.class} by #{other.class}"
        end
      end

      private

      def multiply_point(other)
        [
          red * other.red,
          green * other.green,
          blue * other.blue
        ]
      end

      def multiply_scalar(other)
        [
          red * other,
          green * other,
          blue * other
        ]
      end
    end
  end
end
