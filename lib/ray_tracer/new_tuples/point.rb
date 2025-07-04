# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module NewTuples
    class Point
      include TupleMethods

      attr_reader :x, :y, :z, :w

      def initialize(x, y, z, w = 1)
        @x = x.to_f
        @y = y.to_f
        @z = z.to_f
        @w = w.to_f
      end

      def tuple
        @tuple ||= [x, y, z, w]
      end

      def +(other)
        assert_type!(obj: other, type: Vector)
        super
      end

      def -(other)
        if other.is_a?(self.class)
          return Vector.new(
            x - other.x,
            y - other.y,
            z - other.z
          )
        end

        assert_type!(obj: other, type: Vector)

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

        self.class.new(*multiply_scalar(other.to_f))
      end

      def /(other)
        self * (1.0 / other.to_f)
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
