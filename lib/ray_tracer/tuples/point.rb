# frozen_string_literal: true

module RayTracer
  module Tuples
    class Point < Tuple
      def initialize(x: 0, y: 0, z: 0, w: 1)
        super
      end

      def +(other)
        assert_vector!(other)

        self.class.new(x: x + other.x, y: y + other.y, z: z + other.z)
      end

      def -(other)
        return Vector.new(x: x - other.x, y: y - other.y, z: z - other.z) if other.is_a?(self.class)

        assert_vector!(other)

        self.class.new(x: x - other.x, y: y - other.y, z: z - other.z)
      end
    end
  end
end
