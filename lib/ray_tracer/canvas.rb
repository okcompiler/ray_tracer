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
  end
end
