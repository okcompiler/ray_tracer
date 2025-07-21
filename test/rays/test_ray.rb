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

    assert_equal RayTracer::Point.new(2, 3, 4), ray.position(0)
    assert_equal RayTracer::Point.new(3, 3, 4), ray.position(1)
    assert_equal RayTracer::Point.new(1, 3, 4), ray.position(-1)
    assert_equal RayTracer::Point.new(4.5, 3, 4), ray.position(2.5)
  end
end
