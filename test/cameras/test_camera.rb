# frozen_string_literal: true

require 'test_helper'

class TestCamera < Minitest::Test
  include DefaultWorldHelper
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

  def test_constructing_a_ray_through_the_center_of_the_canvas
    horizontal_size = 201
    vertical_size   = 101
    field_of_view   = PI / 2

    camera = RayTracer::Camera.new(horizontal_size:, vertical_size:, field_of_view:)

    ray = camera.ray_for_pixel(x: 100, y: 50)

    assert_equal RayTracer::Point.origin, ray.origin
    assert_equal RayTracer::Vector.new(0, 0, -1), ray.direction
  end

  def test_constructing_a_ray_through_a_corner_of_the_canvas
    horizontal_size = 201
    vertical_size   = 101
    field_of_view   = PI / 2

    camera = RayTracer::Camera.new(horizontal_size:, vertical_size:, field_of_view:)

    ray = camera.ray_for_pixel(x: 0, y: 0)

    assert_equal RayTracer::Point.origin, ray.origin
    assert_equal RayTracer::Vector.new(0.66519, 0.33259, -0.66851), ray.direction
  end

  def test_constructing_a_ray_when_the_camera_is_transformed
    horizontal_size = 201
    vertical_size   = 101
    field_of_view   = PI / 2

    camera = RayTracer::Camera.new(horizontal_size:, vertical_size:, field_of_view:)
    camera.transform = RayTracer::Matrix.rotate_y(radians: PI / 4) * RayTracer::Matrix.translate(y: -2, z: 5)

    ray = camera.ray_for_pixel(x: 100, y: 50)

    assert_equal RayTracer::Point.new(0, 2, -5), ray.origin
    assert_equal RayTracer::Vector.new(sqrt(2) / 2, 0, -sqrt(2) / 2), ray.direction
  end

  def test_rendering_a_world_with_a_camera
    DefaultWorldHelper.setup

    horizontal_size = 11
    vertical_size   = 11
    field_of_view   = PI / 2

    camera = RayTracer::Camera.new(horizontal_size:, vertical_size:, field_of_view:)

    from = RayTracer::Point.new(0, 0, -5)
    to = RayTracer::Point.origin
    up = RayTracer::Vector.new(0, 1, 0)

    camera.transform = RayTracer::Matrix.view_transform(from:, to:, up:)

    canvas = camera.render(world: @world)

    assert_equal RayTracer::Color.new(0.38066, 0.47583, 0.2855), canvas.pixel_at(5, 5)
  end
end
