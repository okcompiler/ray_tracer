# frozen_string_literal: true

require 'test_helper'

class TestCamera < Minitest::Test
  include Math

  def test_constructing_a_camera
    horizontal_size = 160
    vertical_size   = 120
    field_of_view   = PI / 2

    camera = RayTracer::Camera.new(horizontal_size:, vertical_size:, field_of_view:)

    assert_equal 160, camera.horizontal_size
    assert_equal 120, camera.vertical_size
    assert_equal PI / 2, camera.field_of_view
    assert_equal RayTracer::Matrix.identity, camera.transform
  end

  def test_the_pixel_size_for_a_horizontal_canvas
    horizontal_size = 200
    vertical_size   = 125
    field_of_view   = PI / 2

    camera = RayTracer::Camera.new(horizontal_size:, vertical_size:, field_of_view:)

    assert_in_delta 0.01, camera.pixel_size, DELTA
  end

  def test_the_pixel_size_for_a_vertical_canvas
    horizontal_size = 125
    vertical_size   = 200
    field_of_view   = PI / 2

    camera = RayTracer::Camera.new(horizontal_size:, vertical_size:, field_of_view:)

    assert_in_delta 0.01, camera.pixel_size, DELTA
  end
end
