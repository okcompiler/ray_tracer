# frozen_string_literal: true

require 'test_helper'

class TestStripes < Minitest::Test
  def setup
    @shape = RayTracer::Sphere.new

    @white = RayTracer::Color.white
    @black = RayTracer::Color.black
    @pattern = RayTracer::Patterns::Stripes.new(a: @white, b: @black)
  end

  def test_creating_a_stripe_pattern
    assert_equal @white, @pattern.a
    assert_equal @black, @pattern.b
  end

  def test_a_stripe_pattern_is_constant_in_y
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.origin)
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0, 1, 0))
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0, 2, 0))
  end

  def test_a_stripe_pattern_is_constant_in_z
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.origin)
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0, 0, 1))
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0, 0, 2))
  end

  def test_a_stripe_pattern_alternates_in_x
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.origin)
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(0.9, 0, 0))
    assert_equal @black, @pattern.at_point(point: RayTracer::Point.new(1, 0, 0))
    assert_equal @black, @pattern.at_point(point: RayTracer::Point.new(-0.1, 0, 0))
    assert_equal @black, @pattern.at_point(point: RayTracer::Point.new(-1, 0, 0))
    assert_equal @white, @pattern.at_point(point: RayTracer::Point.new(-1.1, 0, 0))
  end

  def test_stripes_with_an_object_transformation
    @shape.transform = RayTracer::Matrix.scaling(x: 2, y: 2, z: 2)

    world_point = RayTracer::Point.new(1.5, 0, 0)
    color = @pattern.at_shape(shape: @shape, world_point:)

    assert_equal @white, color
  end

  def test_stripes_with_a_pattern_transformation
    @pattern.transform = RayTracer::Matrix.scaling(x: 2, y: 2, z: 2)

    world_point = RayTracer::Point.new(1.5, 0, 0)
    color = @pattern.at_shape(shape: @shape, world_point:)

    assert_equal @white, color
  end

  def test_stripes_with_both_an_object_and_a_pattern_transformation
    @shape.transform = RayTracer::Matrix.scaling(x: 2, y: 2, z: 2)
    @pattern.transform = RayTracer::Matrix.translation(x: 0.5)

    world_point = RayTracer::Point.new(2.5, 0, 0)
    color = @pattern.at_shape(shape: @shape, world_point:)

    assert_equal @white, color
  end
end
