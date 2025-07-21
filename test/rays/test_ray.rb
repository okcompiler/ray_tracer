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
end
