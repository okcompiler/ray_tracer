# frozen_string_literal: true

require 'test_helper'

class TestBasePattern < Minitest::Test
  def setup
    a = RayTracer::Color.white
    b = RayTracer::Color.black
    @pattern = DummyPattern.new(a:, b:)
  end

  class DummyPattern < RayTracer::Patterns::BasePattern
    def pattern_at(point:)
      RayTracer::Color.new(point.x, point.y, point.z)
    end
  end

  def test_the_default_pattern_transformation
    assert_equal RayTracer::Matrix.identity, @pattern.transform
  end

  def test_assigning_a_transformation
    @pattern.transform = RayTracer::Matrix.translation(x: 1, y: 2, z: 3)

    assert_equal RayTracer::Matrix.translation(x: 1, y: 2, z: 3), @pattern.transform
  end

  def test_a_pattern_with_an_object_transformation
    shape = RayTracer::Sphere.new(transform: RayTracer::Matrix.scaling(x: 2, y: 2, z: 2))

    world_point = RayTracer::Point.new(2, 3, 4)
    color = @pattern.pattern_at_shape(shape:, world_point:)

    assert_equal RayTracer::Color.new(1, 1.5, 2), color
  end

  def test_a_pattern_with_a_pattern_transformation
    shape = RayTracer::Sphere.new
    @pattern.transform = RayTracer::Matrix.scaling(x: 2, y: 2, z: 2)

    world_point = RayTracer::Point.new(2, 3, 4)
    color = @pattern.pattern_at_shape(shape:, world_point:)

    assert_equal RayTracer::Color.new(1, 1.5, 2), color
  end

  def test_a_pattern_with_both_an_object_and_a_pattern_transformation
    shape = RayTracer::Sphere.new(transform: RayTracer::Matrix.scaling(x: 2, y: 2, z: 2))
    @pattern.transform = RayTracer::Matrix.translation(x: 0.5, y: 1, z: 1.5)

    world_point = RayTracer::Point.new(2.5, 3, 3.5)
    color = @pattern.pattern_at_shape(shape:, world_point:)

    assert_equal RayTracer::Color.new(0.75, 0.5, 0.25), color
  end
end
