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

      def at_shape(shape:, world_point:)
        # NOTE: Convert world_point to object space, then pattern space.
        at_point(point: transform.inverse * (shape.transform.inverse * world_point))
      end

      # NOTE: Must return an instance of Color.
      def at_point(point:)
        raise NotImplementedError, "#{self.class} must implement #at_point"
      end
    end
  end
end
