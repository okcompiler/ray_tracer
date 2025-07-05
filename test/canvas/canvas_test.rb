# frozen_string_literal: true

require_relative '../test_helper'

class CanvasTest < Minitest::Test
  def test_canvas_has_a_width
    canvas = RayTracer::Canvas.new(width: 10, height: 20)

    assert_in_delta 10.0, canvas.width, DELTA
  end

  def test_canvas_has_a_height
    canvas = RayTracer::Canvas.new(width: 10, height: 20)

    assert_in_delta 20.0, canvas.height, DELTA
  end

  def test_all_pixels_are_black_by_default
    canvas = RayTracer::Canvas.new(width: 10, height: 20)

    # Alias to canvas.at
    # Implement canvas.each ?
    assert_equal canvas.pixels.first, RayTracer::Color.black
  end
end
