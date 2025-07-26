# frozen_string_literal: true

require 'test_helper'

class TestWorld < Minitest::Test
  def test_creating_a_world
    world = RayTracer::World.new

    assert_empty world.objects
    assert_empty world.lights
  end
end

class TestWithDefaultWorld < Minitest::Test
  def setup
    light_position = RayTracer::Point.new(-10, 10, -10)
    light_intensity = RayTracer::Color.new(1, 1, 1)
    @light = RayTracer::Light.new(position: light_position, intensity: light_intensity)

    @sphere1 = RayTracer::Sphere.new
    @sphere1.material.color = RayTracer::Color.new(0.8, 1.0, 0.6)
    @sphere1.material.diffuse = 0.7
    @sphere1.material.specular = 0.2

    @sphere2 = RayTracer::Sphere.new
    @sphere2.transform = RayTracer::Matrix.scaling(x: 0.5, y: 0.5, z: 0.5)

    @world = RayTracer::World.new
    @world.objects << @sphere1
    @world.objects << @sphere2
    @world.lights  << @light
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

    computations = intersection.prepare_computations(ray:)
    color = @world.shade_hit(computations:)

    assert_equal RayTracer::Color.new(0.38066, 0.47583, 0.2855), color
  end

  def test_shading_an_intersection_from_the_inside
    light_position = RayTracer::Point.new(0, 0.25, 0)
    light_intensity = RayTracer::Color.new(1, 1, 1)
    @light = RayTracer::Light.new(position: light_position, intensity: light_intensity)
    @world.lights = [@light]
    origin = RayTracer::Point.new(0, 0, 0)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    shape = @world.objects[1]
    intersection = RayTracer::Intersection.new(t: 0.5, object: shape)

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
end
