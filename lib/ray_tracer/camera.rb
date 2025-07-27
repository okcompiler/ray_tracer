# frozen_string_literal: true

module RayTracer
  class Camera
    include Math

    attr_reader :horizontal_size,
                :vertical_size,
                :field_of_view,
                :transform,
                :pixel_size

    def initialize(horizontal_size:, vertical_size:, field_of_view:, transform: Matrix.identity)
      @horizontal_size = horizontal_size
      @vertical_size   = vertical_size
      @field_of_view   = field_of_view
      @transform       = transform

      half_view = tan(@field_of_view / 2)
      aspect_ratio = @horizontal_size.to_f / @vertical_size

      if aspect_ratio >= 1
        @half_width = half_view
        @half_height = half_view / aspect_ratio
      else
        @half_width = half_view * aspect_ratio
        @half_height = half_view
      end

      @pixel_size = (@half_width * 2) / @horizontal_size
    end
  end
end
