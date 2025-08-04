# frozen_string_literal: true

module RayTracer
  module Patterns
    class Stripes < BasePattern
      def pattern_at(point:) = point.x.floor.even? ? a : b
    end
  end
end
