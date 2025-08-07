# frozen_string_literal: true

module RayTracer
  module Patterns
    class Rings < BasePattern
      include Math

      def at_point(point:)
        sqrt((point.x**2) + (point.z**2)).floor.even? ? a : b
      end
    end
  end
end
