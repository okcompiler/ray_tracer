# frozen_string_literal: true

module RayTracer
  class Canvas
    attr_reader :width, :height, :pixels

    def initialize(width:, height:)
      @width = width
      @height = height
      @pixel_count = width * height
      @pixels = Array.new(@pixel_count, RayTracer::Color.black)
    end

    def [](x, y)
      pixels[(y * width) + x]
    end

    def []=(x, y, value)
      pixels[(y * width) + x] = value
    end
  end
end
