# frozen_string_literal: true

require 'test_helper'

class TestGradient < Minitest::Test
  def test_a_gradient_linearly_interpolates_between_colors
    white = RayTracer::Color.white
    black = RayTracer::Color.black
    pattern = RayTracer::Patterns::Gradient.new(a: white, b: black)

    assert_equal white, pattern.at_point(point: RayTracer::Point.origin)
    assert_equal RayTracer::Color.new(0.75, 0.75, 0.75), pattern.at_point(point: RayTracer::Point.new(0.25, 0, 0))
    assert_equal RayTracer::Color.new(0.5, 0.5, 0.5), pattern.at_point(point: RayTracer::Point.new(0.5, 0, 0))
    assert_equal RayTracer::Color.new(0.25, 0.25, 0.25), pattern.at_point(point: RayTracer::Point.new(0.75, 0, 0))
  end
end
