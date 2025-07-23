# frozen_string_literal: true

module RayTracer
  class Light
    attr_reader :position, :intensity

    def initialize(position:, intensity:)
      @position = position
      @intensity = intensity
    end
  end
end
