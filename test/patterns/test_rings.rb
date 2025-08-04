# frozen_string_literal: true

require 'test_helper'

class TestRings < Minitest::Test
  def test_a_ring_should_extend_in_both_x_and_z
    white = RayTracer::Color.white
    black = RayTracer::Color.black
    pattern = RayTracer::Patterns::Rings.new(a: white, b: black)

    assert_equal white, pattern.at_point(point: RayTracer::Point.origin)
    assert_equal black, pattern.at_point(point: RayTracer::Point.new(1, 0, 0))
    assert_equal black, pattern.at_point(point: RayTracer::Point.new(0, 0, 1))
    # NOTE: 0.708 is just slightly more than sqrt(2) / 2.
    assert_equal black, pattern.at_point(point: RayTracer::Point.new(0.708, 0, 0.708))
  end
end
