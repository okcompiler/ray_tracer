# frozen_string_literal: true

module RayTracer
  class Camera
    include Math

    attr_accessor :transform
    attr_reader :horizontal_size, :vertical_size, :field_of_view, :pixel_size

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

    def ray_for_pixel(x:, y:)
      x_offset = (x + 0.5) * pixel_size
      y_offset = (y + 0.5) * pixel_size

      world_x = half_width - x_offset
      world_y = half_height - y_offset

      pixel = transform.inverse * Point.new(world_x, world_y, -1)
      origin = transform.inverse * Point.origin
      direction = (pixel - origin).normalize

      Ray.new(origin:, direction:)
    end

    def render(world:)
      canvas = Canvas.new(width: horizontal_size, height: vertical_size)

      vertical_size.times do |y|
        horizontal_size.times do |x|
          ray = ray_for_pixel(x:, y:)
          color = world.color_at(ray:)
          canvas[x, y] = color
        end
      end

      canvas
    end

    private

    attr_reader :half_width, :half_height
  end
end
