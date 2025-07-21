# frozen_string_literal: true

module RayTracer
  class Ray
    attr_reader :origin, :direction

    def initialize(origin:, direction:)
      @origin = origin
      @direction = direction
    end
  end
end
