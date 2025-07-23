# frozen_string_literal: true

require_relative '../test_helper'

class TestLight < Minitest::Test
  def test_a_point_light_has_a_position_and_intensity
    intensity = RayTracer::Color.new(1, 1, 1)
    position = RayTracer::Point.origin

    light = RayTracer::Light.new(position:, intensity:)

    assert_equal position, light.position
    assert_equal intensity, light.intensity
  end
end
