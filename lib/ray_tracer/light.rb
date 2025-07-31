# frozen_string_literal: true

module RayTracer
  class Light
    attr_reader :position, :intensity

    def initialize(position:, intensity:)
      @position = position
      @intensity = intensity
    end

    def shadow_ray_from(point:)
      vector = position - point
      [Ray.new(origin: point, direction: vector.normalize), vector.magnitude]
    end
  end
end
