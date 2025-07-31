# frozen_string_literal: true

require 'test_helper'

class TestLight < Minitest::Test
  include Math

  def test_a_point_light_has_a_position_and_intensity
    position = RayTracer::Point.origin
    intensity = RayTracer::Color.white

    light = RayTracer::Light.new(position:, intensity:)

    assert_equal position, light.position
    assert_equal intensity, light.intensity
  end

  def test_finding_the_shadow_ray_from_a_point_light_to_a_point
    position = RayTracer::Point.origin
    intensity = RayTracer::Color.white
    light = RayTracer::Light.new(position:, intensity:)
    point = RayTracer::Point.new(1, 0, 0)

    ray, = light.shadow_ray_from(point:)

    assert_equal point, ray.origin
    assert_equal RayTracer::Vector.new(-1, 0, 0), ray.direction
  end

  def test_finding_the_magnitude_of_the_shadow_ray_vector
    position = RayTracer::Point.origin
    intensity = RayTracer::Color.white
    light = RayTracer::Light.new(position:, intensity:)
    point = RayTracer::Point.new(1, 1, 1)

    _, magnitude = light.shadow_ray_from(point:)

    assert_in_delta sqrt(3), magnitude, DELTA
  end
end
