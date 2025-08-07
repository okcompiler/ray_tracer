# frozen_string_literal: true

module RayTracer
  module Patterns
    class Gradient < BasePattern
      def at_point(point:)
        a + ((b - a) * (point.x - point.x.floor))
      end
    end
  end
end
