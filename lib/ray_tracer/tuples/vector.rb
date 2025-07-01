# frozen_string_literal: true

module RayTracer
  module Tuples
    class Vector < Tuple
      def initialize(x: 0, y: 0, z: 0, w: 0)
        super
      end

      def +(other)
        return other + self if other.is_a?(Point)

        assert_vector!(other)

        self.class.new(x: x + other.x, y: y + other.y, z: z + other.z)
      end

      def -(other)
        assert_vector!(other)

        self.class.new(x: x - other.x, y: y - other.y, z: z - other.z)
      end

      def magnitude
        @magnitude ||= Math.sqrt((x**2) + (y**2) + (z**2) + (w**2))
      end

      def normalize
        Vector.new(
          x: x / magnitude,
          y: y / magnitude,
          z: z / magnitude,
          w: w / magnitude
        )
      end

      def dot(other)
        (x * other.x) +
          (y * other.y) +
          (z * other.z) +
          (w * other.w)
      end

      def cross(other)
        Vector.new(
          x: (y * other.z) - (z * other.y),
          y: (z * other.x) - (x * other.z),
          z: (x * other.y) - (y * other.x)
        )
      end
    end
  end
end
