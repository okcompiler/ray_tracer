# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module Tuples
    class Point
      include TupleMethods

      class << self
        def origin
          new(0, 0, 0)
        end
      end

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
      alias to_a tuple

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
        super
      end

      # Negation unary minus operator
      def -@ = self.class.new(-x, -y, -z, -w)

      def /(other)
        self * (1.0 / other.to_f)
      end
    end
  end
end
