# frozen_string_literal: true

module RayTracer
  module Patterns
    class BasePattern
      attr_accessor :transform
      attr_reader :a, :b

      def initialize(a:, b:, transform: Matrix.identity)
        @a = a
        @b = b
        @transform = transform
      end

      def pattern_at_shape(shape:, world_point:)
        # NOTE: Convert world_point to object space, then pattern space.
        pattern_at(point: transform.inverse * (shape.transform.inverse * world_point))
      end

      # NOTE: Must return an instance of Color.
      def pattern_at(point:)
        raise NotImplementedError, "#{self.class} must implement #pattern_at"
      end
    end
  end
end
