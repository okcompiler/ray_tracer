# frozen_string_literal: true

module RayTracer
  class Canvas
    OutOfBoundsError = Class.new(StandardError)

    PPM_IDENTIFIER       = 'P3'
    MIN_COLOR_VALUE      = 0
    MAX_COLOR_VALUE      = 255
    PPM_ROW_LENGTH_LIMIT = 70
    CHANNELS_PER_PIXEL   = 3

    attr_reader :width, :height, :pixel_count
    attr_accessor :pixels

    def initialize(width:, height:)
      puts '[Warning] Canvas dimensions should be specified as Integers' unless [width, height].all?(Integer)

      @width = width.to_i
      @height = height.to_i
      @pixel_count = @width * @height
      @pixels = Array.new(@pixel_count, Color.black)
    end

    def [](x, y)
      pixels[(y * width) + x]
    end
    alias pixel_at []

    def []=(x, y, value)
      if out_of_bounds?(x:, y:)
        raise OutOfBoundsError,
              "Coordinates (x: #{x}, y: #{y}) are beyond the Canvas dimensions (width: #{width}, height: #{height})"
      end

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
      result = []

      clamped_channels.each_slice(channels_per_row) do |row|
        row = row.join(' ')

        result << "#{row}\n" and next if row.length <= PPM_ROW_LENGTH_LIMIT

        start = 0
        finish = PPM_ROW_LENGTH_LIMIT

        while row.length > finish
          slice = row[start...finish]

          # NOTE: This will insert a line break at character 70, or walk
          # backwards until a space character is found.
          finish -= 1 until slice[finish - 1] == ' '

          slice[finish - 1] = "\n"
          result << slice[start...finish]

          row = row[finish..]
        end

        result << "#{row}\n"
      end

      result.join
    end

    private

    def out_of_bounds?(x:, y:)
      x.negative? || x >= width || y.negative? || y >= height
    end

    def image_dimensions
      "#{width} #{height}"
    end

    def channels_per_row
      width * CHANNELS_PER_PIXEL
    end

    def clamped_channels
      @clamped_channels ||= pixels.map(&:tuple).flatten.map do |channel|
        (channel * MAX_COLOR_VALUE).clamp(MIN_COLOR_VALUE, MAX_COLOR_VALUE).ceil
      end
    end
  end
end
