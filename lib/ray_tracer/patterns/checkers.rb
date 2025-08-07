# frozen_string_literal: true

module RayTracer
  module Patterns
    class Checkers < BasePattern
      include Math

      def at_point(point:)
        (point.x.floor + point.y.floor + point.z.floor).even? ? a : b
      end
    end
  end
end
