# frozen_string_literal: true

module RayTracer
  module Patterns
    class Gradient < BasePattern
      def pattern_at(point:) = a + ((b - a) * (point.x - point.x.floor))
    end
  end
end
