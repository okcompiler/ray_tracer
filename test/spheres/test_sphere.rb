# frozen_string_literal: true

require_relative '../test_helper'

class TestSphere < Minitest::Test
  def test_a_sphere_has_an_id
    sphere = RayTracer::Sphere.new

    assert_equal sphere.id, sphere.object_id
  end

  def test_a_sphere_has_a_center_at_the_origin
    sphere = RayTracer::Sphere.new

    assert_equal RayTracer::Point.origin, sphere.center
  end

  def test_spheres_are_unique
    sphere1 = RayTracer::Sphere.new
    sphere2 = RayTracer::Sphere.new

    refute_equal sphere1.id, sphere2.id
  end

  def test_a_ray_intersects_a_sphere_at_two_points
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new

    intersections = sphere.intersect_with(ray:)

    assert_instance_of RayTracer::Intersections, intersections
    assert_equal 2, intersections.count
    assert_instance_of RayTracer::Intersection, intersections[0]
    assert_instance_of RayTracer::Intersection, intersections[1]
    assert_in_delta 4.0, intersections[0].t, DELTA
    assert_in_delta 6.0, intersections[1].t, DELTA
  end

  def test_a_ray_intersects_a_sphere_at_a_tangent
    origin = RayTracer::Point.new(0, 1, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new

    intersections = sphere.intersect_with(ray:)

    assert_instance_of RayTracer::Intersections, intersections
    assert_equal 2, intersections.count
    assert_in_delta 5.0, intersections[0].t, DELTA
    assert_in_delta 5.0, intersections[1].t, DELTA
  end

  def test_a_ray_misses_a_sphere
    origin = RayTracer::Point.new(0, 2, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new

    intersections = sphere.intersect_with(ray:)

    assert_instance_of RayTracer::Intersections, intersections
    assert_equal 0, intersections.count
    assert_predicate intersections, :empty?
  end

  def test_a_ray_originates_inside_a_sphere
    origin = RayTracer::Point.new(0, 0, 0)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new

    intersections = sphere.intersect_with(ray:)

    assert_equal 2, intersections.count
    assert_in_delta(-1.0, intersections.first.t, DELTA)
    assert_in_delta 1.0, intersections.last.t, DELTA
  end

  def test_a_sphere_is_behind_a_ray
    origin = RayTracer::Point.new(0, 0, 5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new

    intersections = sphere.intersect_with(ray:)

    assert_equal 2, intersections.count
    assert_in_delta(-6.0, intersections.first.t, DELTA)
    assert_in_delta(-4.0, intersections.last.t, DELTA)
  end

  def test_intersect_sets_the_object_on_the_intersection
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new

    intersections = sphere.intersect_with(ray:)

    assert_equal 2, intersections.count
    assert_equal sphere, intersections[0].object
    assert_equal sphere, intersections[1].object
  end
end
