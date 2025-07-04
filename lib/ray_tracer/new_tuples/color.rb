# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module NewTuples
    class Color
      include TupleMethods

      attr_reader :red, :green, :blue

      def initialize(red: 0.0, green: 0.0, blue: 0.0)
        @red = red.to_f
        @green = green.to_f
        @blue = blue.to_f
      end

      def ==(other)
        return false unless other.is_a?(self.class)

        within_delta?(red, other.red) &&
          within_delta?(green, other.green) &&
          within_delta?(blue, other.blue)
      end
      alias eql? ==

      def hash
        [red, green, blue].hash
      end

      def +(other)
        assert_type!(obj: other, type: self.class)

        self.class.new(
          red: red + other.red,
          green: green + other.green,
          blue: blue + other.blue
        )
      end

      def -(other)
        assert_type!(obj: other, type: self.class)

        self.class.new(
          red: red - other.red,
          green: green - other.green,
          blue: blue - other.blue
        )
      end

      def *(other)
        case other
        when self.class
          self.class.new(**multiply_point(other))
        when Numeric
          self.class.new(**multiply_scalar(other.to_f))
        else
          raise TypeError, "Cannot multiply #{self.class} by #{other.class}"
        end
      end

      private

      def multiply_point(other)
        {
          red: red * other.red,
          green: green * other.green,
          blue: blue * other.blue
        }
      end

      def multiply_scalar(other)
        {
          red: red * other,
          green: green * other,
          blue: blue * other
        }
      end
    end
  end
end
