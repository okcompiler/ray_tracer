# frozen_string_literal: true

require_relative '../test_helper'

class TestCanvas < Minitest::Test
  def setup
    @canvas = RayTracer::Canvas.new(width: 5, height: 3)
  end

  def test_canvas_has_a_width
    assert_equal 5, @canvas.width
  end

  def test_canvas_has_a_height
    assert_equal 3, @canvas.height
  end

  def test_all_pixels_are_black_by_default
    # TODO: Alias to canvas.at
    assert_equal RayTracer::Color.black, @canvas.pixels.first
  end

  def test_writing_to_a_pixel
    @canvas = RayTracer::Canvas.new(width: 10, height: 20)
    red = RayTracer::Color.red

    @canvas[2, 3] = red
    pixel = @canvas[2, 3]

    assert_equal red, pixel
    assert_equal red, @canvas.pixels[32]
  end

  def test_writing_to_a_pixel_on_an_edge
    red = RayTracer::Color.red

    @canvas[4, 0] = red
    pixel = @canvas[4, 0]

    assert_equal red, pixel
    assert_equal red, @canvas.pixels[4]
  end

  def test_writing_to_a_pixel_outside_the_width
    error = assert_raises(RayTracer::Canvas::OutOfBoundsError) do
      @canvas[5, 0] = RayTracer::Color.red
    end

    assert_equal 'Coordinates (x: 5, y: 0) are beyond the Canvas dimensions (width: 5, height: 3)', error.message
  end

  def test_writing_to_a_pixel_less_than_the_width
    error = assert_raises(RayTracer::Canvas::OutOfBoundsError) do
      @canvas[-1, 0] = RayTracer::Color.red
    end

    assert_equal 'Coordinates (x: -1, y: 0) are beyond the Canvas dimensions (width: 5, height: 3)', error.message
  end

  def test_writing_to_a_pixel_less_than_the_height
    error = assert_raises(RayTracer::Canvas::OutOfBoundsError) do
      @canvas[1, -1] = RayTracer::Color.red
    end

    assert_equal 'Coordinates (x: 1, y: -1) are beyond the Canvas dimensions (width: 5, height: 3)', error.message
  end

  def test_writing_to_a_pixel_greater_than_the_height
    error = assert_raises(RayTracer::Canvas::OutOfBoundsError) do
      @canvas[1, 3] = RayTracer::Color.red
    end

    assert_equal 'Coordinates (x: 1, y: 3) are beyond the Canvas dimensions (width: 5, height: 3)', error.message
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
