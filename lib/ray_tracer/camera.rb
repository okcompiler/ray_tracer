# frozen_string_literal: true

module RayTracer
  class Camera
    attr_reader :horizontal_size, :vertical_size, :field_of_view, :transform

    def initialize(horizontal_size:, vertical_size:, field_of_view:, transform: Matrix.identity)
      @horizontal_size = horizontal_size
      @vertical_size = vertical_size
      @field_of_view = field_of_view
      @transform = transform
    end
  end
end
