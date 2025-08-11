# frozen_string_literal: true

require 'test_helper'
require 'timeout'

class TestWorld < Minitest::Test
  def test_creating_a_world
    world = RayTracer::World.new

    assert_empty world.objects
    assert_empty world.lights
  end

  def test_shading_an_intersection_in_shadow
    light_position = RayTracer::Point.new(0, 0, -10)
    light_intensity = RayTracer::Color.white
    light = RayTracer::Light.new(position: light_position, intensity: light_intensity)

    sphere1 = RayTracer::Sphere.new

    sphere2 = RayTracer::Sphere.new
    sphere2.transform = RayTracer::Matrix.translation(z: 10)

    world = RayTracer::World.new
    world.add_objects(sphere1, sphere2)
    world.add_lights(light)

    origin = RayTracer::Point.new(0, 0, 5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersection = RayTracer::Intersection.new(t: 4, object: sphere2)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)
    color = world.shade_hit(computations:)

    assert_equal RayTracer::Color.new(0.1, 0.1, 0.1), color
  end

  # NOTE: This test's usefulness is debatable, as the functionality is already
  # tested in another test, and if that one passes then the fact that nothing
  # happened already proves this test. Nevertheless, this was tested using a
  # timeout function and a duration heuristic of 2 seconds.
  def test_mutually_reflective_surfaces_do_not_lead_to_infinite_recursion
    position = RayTracer::Point.origin
    intensity = RayTracer::Color.white
    light = RayTracer::Light.new(position:, intensity:)

    lower_plane = RayTracer::Plane.new
    lower_plane.material.reflective = 1
    lower_plane.transform = RayTracer::Matrix.translation(y: -1)

    upper_plane = RayTracer::Plane.new
    upper_plane.material.reflective = 1
    upper_plane.transform = RayTracer::Matrix.translation(y: 1)

    world = RayTracer::World.new
    world.add_lights(light)
    world.add_objects(lower_plane, upper_plane)

    origin = RayTracer::Point.origin
    direction = RayTracer::Vector.new(0, 1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)

    Timeout.timeout(2) { world.color_at(ray:) }
  end
end

class TestWithDefaultWorld < Minitest::Test
  include DefaultWorldHelper
  include TestPatternHelper
  include Math

  def setup
    super
    setup_default_world
  end

  def test_the_default_world
    assert_equal @light, @world.lights.first
    assert_includes @world.objects, @sphere1
    assert_includes @world.objects, @sphere2
  end

  def test_intersect_a_world_with_a_ray
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersections = @world.intersect_with(ray:)

    assert_equal 4, intersections.count
    assert_in_delta 4.0, intersections[0].t
    assert_in_delta 4.5, intersections[1].t
    assert_in_delta 5.5, intersections[2].t
    assert_in_delta 6.0, intersections[3].t
  end

  def test_shading_an_intersection
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    shape = @world.objects[0]
    intersection = RayTracer::Intersection.new(t: 4, object: shape)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)
    color = @world.shade_hit(computations:)

    assert_equal RayTracer::Color.new(0.38066, 0.47583, 0.2855), color
  end

  def test_shading_an_intersection_from_the_inside
    light_position = RayTracer::Point.new(0, 0.25, 0)
    light_intensity = RayTracer::Color.white
    @light = RayTracer::Light.new(position: light_position, intensity: light_intensity)
    @world.lights = [@light]
    origin = RayTracer::Point.new(0, 0, 0)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    shape = @world.objects[1]
    intersection = RayTracer::Intersection.new(t: 0.5, object: shape)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)
    color = @world.shade_hit(computations:)

    assert_equal RayTracer::Color.new(0.90498, 0.90498, 0.90498), color
  end

  def test_the_color_when_a_ray_misses
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)

    color = @world.color_at(ray:)

    assert_equal RayTracer::Color.black, color
  end

  def test_the_color_when_a_ray_hits
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)

    color = @world.color_at(ray:)

    assert_equal RayTracer::Color.new(0.38066, 0.47583, 0.2855), color
  end

  def test_the_color_with_an_intersection_behind_the_ray
    outer = @world.objects[0]
    outer.material.ambient = 1
    inner = @world.objects[1]
    inner.material.ambient = 1
    origin = RayTracer::Point.new(0, 0, 0.75)
    direction = RayTracer::Vector.new(0, 0, -1)
    ray = RayTracer::Ray.new(origin:, direction:)

    color = @world.color_at(ray:)

    assert_equal inner.material.color, color
  end

  def test_there_is_no_shadow_when_nothing_is_collinear_with_point_and_light
    point = RayTracer::Point.new(0, 10, 0)

    refute @world.shadowed_at?(point:, light: @light)
  end

  def test_the_shadow_when_an_object_is_between_the_point_and_the_light
    point = RayTracer::Point.new(10, -10, 10)

    assert @world.shadowed_at?(point:, light: @light)
  end

  def test_there_is_no_shadow_when_an_object_is_behind_the_light
    point = RayTracer::Point.new(-20, 20, -20)

    refute @world.shadowed_at?(point:, light: @light)
  end

  def test_there_is_no_shadow_when_an_object_is_behind_the_point
    point = RayTracer::Point.new(-2, 2, -2)

    refute @world.shadowed_at?(point:, light: @light)
  end

  def test_the_reflected_color_for_a_nonreflective_material
    origin = RayTracer::Point.origin
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    @sphere2.material.ambient = 1
    intersection = RayTracer::Intersection.new(t: 1, object: @sphere2)
    RayTracer::Intersections.new(intersection)
    computations = intersection.prepare_computations(ray:)

    color = @world.reflected_color(computations:, remaining: 0)

    assert_equal RayTracer::Color.black, color
  end

  def test_the_reflected_color_for_a_reflective_material
    transform = RayTracer::Matrix.translation(y: -1)
    shape = RayTracer::Plane.new(transform:)
    shape.material.reflective = 0.5
    @world.add_objects(shape)

    origin = RayTracer::Point.new(0, 0, -3)
    direction = RayTracer::Vector.new(0, -sqrt(2) / 2, sqrt(2) / 2)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersection = RayTracer::Intersection.new(t: sqrt(2), object: shape)
    RayTracer::Intersections.new(intersection)
    computations = intersection.prepare_computations(ray:)

    color = @world.reflected_color(computations:, remaining: 4)

    assert_equal RayTracer::Color.new(0.19033, 0.23791, 0.14274), color
  end

  def test_shading_with_a_reflective_material
    transform = RayTracer::Matrix.translation(y: -1)
    shape = RayTracer::Plane.new(transform:)
    shape.material.reflective = 0.5
    @world.add_objects(shape)

    origin = RayTracer::Point.new(0, 0, -3)
    direction = RayTracer::Vector.new(0, -sqrt(2) / 2, sqrt(2) / 2)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersection = RayTracer::Intersection.new(t: sqrt(2), object: shape)
    RayTracer::Intersections.new(intersection)
    computations = intersection.prepare_computations(ray:)

    color = @world.shade_hit(computations:)

    assert_equal RayTracer::Color.new(0.87675, 0.92434, 0.82917), color
  end

  def test_the_reflected_color_at_the_maximum_recursive_depth
    transform = RayTracer::Matrix.translation(y: -1)
    shape = RayTracer::Plane.new(transform:)
    shape.material.reflective = 0.5
    @world.add_objects(shape)

    origin = RayTracer::Point.new(0, 0, -3)
    direction = RayTracer::Vector.new(0, -sqrt(2) / 2, sqrt(2) / 2)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersection = RayTracer::Intersection.new(t: sqrt(2), object: shape)
    RayTracer::Intersections.new(intersection)
    computations = intersection.prepare_computations(ray:)

    color = @world.reflected_color(computations:, remaining: 0)

    assert_equal RayTracer::Color.black, color
  end

  def test_the_refracted_color_with_an_opaque_surface
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    i1 = RayTracer::Intersection.new(t: 4, object: @sphere1)
    i2 = RayTracer::Intersection.new(t: 6, object: @sphere1)
    RayTracer::Intersections.new(i1, i2)

    computations = i1.prepare_computations(ray:)
    color = @world.refracted_color(computations:, remaining: 5)

    assert_equal RayTracer::Color.black, color
  end

  def test_the_refracted_color_at_the_maximum_recursive_depth
    @sphere1.material.transparency = 1.0
    @sphere1.material.refractive_index = 1.5
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    i1 = RayTracer::Intersection.new(t: 4, object: @sphere1)
    i2 = RayTracer::Intersection.new(t: 6, object: @sphere1)
    RayTracer::Intersections.new(i1, i2)

    computations = i1.prepare_computations(ray:)
    color = @world.refracted_color(computations:, remaining: 0)

    assert_equal RayTracer::Color.black, color
  end

  def test_the_refracted_color_under_total_internal_reflection
    @sphere1.material.transparency = 1.0
    @sphere1.material.refractive_index = 1.5
    origin = RayTracer::Point.new(0, 0, sqrt(2) / 2)
    direction = RayTracer::Vector.new(0, 1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)
    i1 = RayTracer::Intersection.new(t: -sqrt(2) / 2, object: @sphere1)
    i2 = RayTracer::Intersection.new(t: sqrt(2) / 2, object: @sphere1)
    RayTracer::Intersections.new(i1, i2)

    computations = i2.prepare_computations(ray:)
    color = @world.refracted_color(computations:, remaining: 5)

    assert_equal RayTracer::Color.black, color
  end

  def test_the_refracted_color_with_a_refracted_ray
    @sphere1.material.ambient = 1.0
    @sphere1.material.pattern = setup_test_pattern
    @sphere2.material.transparency = 1.0
    @sphere2.material.refractive_index = 1.5
    origin = RayTracer::Point.new(0, 0, 0.1)
    direction = RayTracer::Vector.new(0, 1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)
    i1 = RayTracer::Intersection.new(t: -0.9899, object: @sphere1)
    i2 = RayTracer::Intersection.new(t: -0.4899, object: @sphere2)
    i3 = RayTracer::Intersection.new(t: 0.4899,  object: @sphere2)
    i4 = RayTracer::Intersection.new(t: 0.9899,  object: @sphere1)
    RayTracer::Intersections.new(i1, i2, i3, i4)

    computations = i3.prepare_computations(ray:)
    color = @world.refracted_color(computations:, remaining: 5)

    assert_equal RayTracer::Color.new(0, 0.99887, 0.04722), color
  end

  def test_shading_with_a_transparent_material
    floor = RayTracer::Plane.new
    floor.transform = RayTracer::Matrix.translation(y: -1)
    floor.material.transparency = 0.5
    floor.material.refractive_index = 1.5
    ball = RayTracer::Sphere.new
    ball.material.color = RayTracer::Color.red
    ball.material.ambient = 0.5
    ball.transform = RayTracer::Matrix.translation(y: -3.5, z: -0.5)
    @world.add_objects(floor, ball)
    origin = RayTracer::Point.new(0, 0, -3)
    direction = RayTracer::Vector.new(0, -sqrt(2) / 2, sqrt(2) / 2)
    ray = RayTracer::Ray.new(origin:, direction:)
    intersection = RayTracer::Intersection.new(t: sqrt(2), object: floor)
    RayTracer::Intersections.new(intersection)
    computations = intersection.prepare_computations(ray:)

    color = @world.shade_hit(computations:, remaining: 5)

    assert_equal RayTracer::Color.new(0.93642, 0.68642, 0.68642), color
  end

  def test_shading_with_a_reflective_and_transparent_material
    origin = RayTracer::Point.new(0, 0, -3)
    direction = RayTracer::Vector.new(0, -sqrt(2) / 2, sqrt(2) / 2)
    ray = RayTracer::Ray.new(origin:, direction:)
    floor = RayTracer::Plane.new
    floor.transform = RayTracer::Matrix.translation(y: -1)
    floor.material.reflective = 0.5
    floor.material.transparency = 0.5
    floor.material.refractive_index = 1.5
    ball = RayTracer::Sphere.new
    ball.material.color = RayTracer::Color.red
    ball.material.ambient = 0.5
    ball.transform = RayTracer::Matrix.translation(y: -3.5, z: -0.5)
    @world.add_objects(floor, ball)
    intersection = RayTracer::Intersection.new(t: sqrt(2), object: floor)
    RayTracer::Intersections.new(intersection)
    computations = intersection.prepare_computations(ray:)

    color = @world.shade_hit(computations:, remaining: 5)

    assert_equal RayTracer::Color.new(0.93391, 0.69643, 0.69243), color
  end
end
