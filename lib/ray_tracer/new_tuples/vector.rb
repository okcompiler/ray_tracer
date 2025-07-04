# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module NewTuples
    class Vector
      include TupleMethods

      attr_reader :x, :y, :z, :w

      def initialize(x, y, z, w = 0)
        @x = x.to_f
        @y = y.to_f
        @z = z.to_f
        @w = w.to_f
      end

      def tuple
        @tuple ||= [x, y, z, w]
      end

      def +(other)
        return other + self if other.is_a?(Point)

        assert_type!(obj: other, type: self.class)
        super
      end

      def -(other)
        assert_type!(obj: other, type: self.class)

        self.class.new(
          x - other.x,
          y - other.y,
          z - other.z
        )
      end

      # Negation unary minus operator
      def -@ = self.class.new(-x, -y, -z, -w)

      def *(other)
        assert_type!(obj: other, type: Numeric)

        self.class.new(*multiply_scalar(other))
      end

      def /(other)
        self * (1.0 / other.to_f)
      end

      def magnitude
        @magnitude ||= Math.sqrt((x**2) + (y**2) + (z**2) + (w**2))
      end

      def normalize
        self.class.new(
          x / magnitude,
          y / magnitude,
          z / magnitude,
          w / magnitude
        )
      end

      def dot(other)
        (x * other.x) +
          (y * other.y) +
          (z * other.z) +
          (w * other.w)
      end

      def cross(other)
        self.class.new(
          (y * other.z) - (z * other.y),
          (z * other.x) - (x * other.z),
          (x * other.y) - (y * other.x)
        )
      end

      private

      def multiply_scalar(other)
        [
          x * other,
          y * other,
          z * other,
          w * other
        ]
      end
    end
  end
end
