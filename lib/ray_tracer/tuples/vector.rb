# frozen_string_literal: true

require_relative 'tuple_methods'

module RayTracer
  module Tuples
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
      alias to_a tuple

      def +(other)
        return other + self if other.is_a?(Point)

        assert_type!(obj: other, type: self.class)
        super
      end

      def -(other)
        assert_type!(obj: other, type: self.class)
        super
      end

      # Negation unary minus operator
      def -@ = self.class.new(-x, -y, -z, -w)

      def /(other)
        self * (1.0 / other.to_f)
      end

      def magnitude
        @magnitude ||= Math.sqrt(tuple.map { |attribute| attribute**2 }.sum)
      end

      def normalize
        self.class.new(
          *tuple.map { |attribute| attribute / magnitude }
        )
      end

      def dot(other)
        tuple.zip(other.tuple).map { |attribute_pair| attribute_pair.reduce(:*) }.sum
      end

      def cross(other) # rubocop:disable Metrics/AbcSize
        self.class.new(
          (y * other.z) - (z * other.y),
          (z * other.x) - (x * other.z),
          (x * other.y) - (y * other.x)
        )
      end

      def reflect(normal:)
        self - (normal * 2 * dot(normal))
      end
    end
  end
end
