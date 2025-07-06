# frozen_string_literal: true

module RayTracer
  class Canvas
    PPM_IDENTIFIER  = 'P3'
    MIN_COLOR_VALUE = 0
    MAX_COLOR_VALUE = 255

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

    def to_ppm
      ppm_header + ppm_pixels
    end

    def ppm_header
      <<~HEADER
        #{PPM_IDENTIFIER}
        #{image_dimensions}
        #{MAX_COLOR_VALUE}
      HEADER
    end

    def ppm_pixels
      data = pixels.map(&:tuple).flatten.map do |channel|
        (channel * MAX_COLOR_VALUE).clamp(MIN_COLOR_VALUE, MAX_COLOR_VALUE).ceil
      end

      result = []
      data.each_slice(num_ppm_columns) do |row|
        result << "#{row.join(' ')}\n"
      end
      result.join
    end

    private

    def image_dimensions
      "#{width} #{height}"
    end

    def num_ppm_columns
      width * 3
    end
  end
end
