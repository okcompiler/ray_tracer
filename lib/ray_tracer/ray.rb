# frozen_string_literal: true

module RayTracer
  class Ray
    attr_reader :origin, :direction

    def initialize(origin:, direction:)
      @origin = origin
      @direction = direction
    end

    def position(t:)
      origin + (direction * t)
    end

    def transform(matrix:)
      self.class.new(origin: matrix * origin, direction: matrix * direction)
    end
  end
end
