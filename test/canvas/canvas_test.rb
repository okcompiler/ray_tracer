# frozen_string_literal: true

require_relative '../test_helper'

class CanvasTest < Minitest::Test
  def setup
    @canvas = RayTracer::Canvas.new(width: 5, height: 3)
  end

  def test_canvas_has_a_width
    assert_in_delta 5.0, @canvas.width, DELTA
  end

  def test_canvas_has_a_height
    assert_in_delta 3.0, @canvas.height, DELTA
  end

  def test_all_pixels_are_black_by_default
    # TODO: Alias to canvas.at
    assert_equal @canvas.pixels.first, RayTracer::Color.black
  end

  def test_writing_to_a_pixel
    @canvas = RayTracer::Canvas.new(width: 10, height: 20)
    red = RayTracer::Color.red

    @canvas[2, 3] = red
    pixel = @canvas[2, 3]

    assert_equal pixel, red
    assert_equal @canvas.pixels[32], red
  end

  def test_canvas_to_ppm
    color1 = RayTracer::Color.new(1.5, 0, 0)
    color2 = RayTracer::Color.new(0, 0.5, 0)
    color3 = RayTracer::Color.new(-0.5, 0, 1)

    @canvas[0, 0] = color1
    @canvas[2, 1] = color2
    @canvas[4, 2] = color3

    expected = <<~OUTPUT
      P3
      5 3
      255
      255 0 0 0 0 0 0 0 0 0 0 0 0 0 0
      0 0 0 0 0 0 0 128 0 0 0 0 0 0 0
      0 0 0 0 0 0 0 0 0 0 0 0 0 0 255
    OUTPUT

    assert_output(expected) { puts @canvas.to_ppm }
  end

  def test_splitting_long_lines_in_ppm_files
    @canvas = RayTracer::Canvas.new(width: 10, height: 2)
    @canvas.pixels = Array.new(@canvas.pixel_count, RayTracer::Color.new(1, 0.8, 0.6))

    expected = <<~OUTPUT
      P3
      10 2
      255
      255 204 153 255 204 153 255 204 153 255 204 153 255 204 153 255 204
      153 255 204 153 255 204 153 255 204 153 255 204 153
      255 204 153 255 204 153 255 204 153 255 204 153 255 204 153 255 204
      153 255 204 153 255 204 153 255 204 153 255 204 153
    OUTPUT

    assert_output(expected) { puts @canvas.to_ppm }
  end

  def test_splitting_long_lines_multiple_times_in_ppm_files
    @canvas = RayTracer::Canvas.new(width: 12, height: 2)
    @canvas.pixels = Array.new(@canvas.pixel_count, RayTracer::Color.new(1, 0.8, 0.6))

    expected = <<~OUTPUT
      P3
      12 2
      255
      255 204 153 255 204 153 255 204 153 255 204 153 255 204 153 255 204
      153 255 204 153 255 204 153 255 204 153 255 204 153 255 204 153 255
      204 153
      255 204 153 255 204 153 255 204 153 255 204 153 255 204 153 255 204
      153 255 204 153 255 204 153 255 204 153 255 204 153 255 204 153 255
      204 153
    OUTPUT

    assert_output(expected) { puts @canvas.to_ppm }
  end

  def test_ppm_files_are_terminated_by_a_newline_character
    assert_equal "\n", @canvas.to_ppm[-1]
  end
end
