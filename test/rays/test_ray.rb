# frozen_string_literal: true

require_relative '../test_helper'

class TestRay < Minitest::Test
  def test_creating_and_querying_a_ray
    origin = RayTracer::Point.new(1, 2, 3)
    direction = RayTracer::Vector.new(4, 5, 6)
    ray = RayTracer::Ray.new(origin:, direction:)

    assert_equal origin, ray.origin
    assert_equal direction, ray.direction
  end

  def test_computing_a_point_from_a_distance
    origin = RayTracer::Point.new(2, 3, 4)
    direction = RayTracer::Vector.new(1, 0, 0)
    ray = RayTracer::Ray.new(origin:, direction:)

    assert_equal RayTracer::Point.new(2, 3, 4), ray.position(t: 0)
    assert_equal RayTracer::Point.new(3, 3, 4), ray.position(t: 1)
    assert_equal RayTracer::Point.new(1, 3, 4), ray.position(t: -1)
    assert_equal RayTracer::Point.new(4.5, 3, 4), ray.position(t: 2.5)
  end

  def test_translating_a_ray
    origin = RayTracer::Point.new(1, 2, 3)
    direction = RayTracer::Vector.new(0, 1, 0)
    ray1 = RayTracer::Ray.new(origin:, direction:)
    matrix = RayTracer::Matrix.translation(x: 3, y: 4, z: 5)

    ray2 = ray1.transform(matrix:)

    refute_same ray1, ray2
    assert_equal RayTracer::Point.new(4, 6, 8), ray2.origin
    assert_equal RayTracer::Vector.new(0, 1, 0), ray2.direction
  end

  def test_scaling_a_ray
    origin = RayTracer::Point.new(1, 2, 3)
    direction = RayTracer::Vector.new(0, 1, 0)
    ray1 = RayTracer::Ray.new(origin:, direction:)
    matrix = RayTracer::Matrix.scaling(x: 2, y: 3, z: 4)

    ray2 = ray1.transform(matrix:)

    refute_same ray1, ray2
    assert_equal RayTracer::Point.new(2, 6, 12), ray2.origin
    assert_equal RayTracer::Vector.new(0, 3, 0), ray2.direction
  end
end
