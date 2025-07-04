# frozen_string_literal: true

module RayTracer
  module NewTuples
    class Color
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
        assert_color!(other)

        self.class.new(red: red + other.red, green: green + other.green, blue: blue + other.blue)
      end

      def -(other)
        assert_color!(other)

        self.class.new(red: red - other.red, green: green - other.green, blue: blue - other.blue)
      end

      def *(other)
        if other.is_a?(self.class)
          self.class.new(red: red * other.red, green: green * other.green, blue: blue * other.blue)
        elsif other.respond_to?(:to_f)
          other = other.to_f
          self.class.new(red: red * other, green: green * other, blue: blue * other)
        else
          raise TypeError
        end
      end

      # This allows things like scalar * tuple AND tuple * scalar
      def coerce(other)
        [self, other]
      end

      private

      def within_delta?(a, b)
        (a - b).abs < Float::EPSILON
      end

      def assert_color!(obj)
        raise TypeError unless obj.is_a?(self.class)
      end
    end
  end
end
