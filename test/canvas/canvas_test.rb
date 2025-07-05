# frozen_string_literal: true

require_relative '../test_helper'

class CanvasTest < Minitest::Test
  def setup
    @canvas = RayTracer::Canvas.new(width: 10, height: 20)
  end

  def test_canvas_has_a_width
    assert_in_delta 10.0, @canvas.width, DELTA
  end

  def test_canvas_has_a_height
    assert_in_delta 20.0, @canvas.height, DELTA
  end

  def test_all_pixels_are_black_by_default
    # Alias to canvas.at
    # Implement canvas.each ?
    assert_equal @canvas.pixels.first, RayTracer::Color.black
  end

  def test_writing_to_a_pixel
    red = RayTracer::Color.red

    @canvas[2, 3] = red
    pixel = @canvas[2, 3]

    assert_equal pixel, red
    assert_equal @canvas.pixels[32], red
  end
end
