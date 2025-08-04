# frozen_string_literal: true

require 'test_helper'

class TestCheckers < Minitest::Test
  def setup
    @white = RayTracer::Color.white
    @black = RayTracer::Color.black
    @pattern = RayTracer::Patterns::Checkers.new(a: @white, b: @black)
  end

  def test_checkers_should_repeat_in_x
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.origin)
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0.99, 0, 0))
    assert_equal @black, @pattern.at_point(point: RayTracer::Point.new(1.01, 0, 0))
  end

  def test_checkers_should_repeat_in_y
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.origin)
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0, 0.99, 0))
    assert_equal @black, @pattern.at_point(point: RayTracer::Point.new(0, 1.01, 0))
  end

  def test_checkers_should_repeat_in_z
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.origin)
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0, 0, 0.99))
    assert_equal @black, @pattern.at_point(point: RayTracer::Point.new(0, 0, 1.01))
  end
end
