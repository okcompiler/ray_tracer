# frozen_string_literal: true

require 'test_helper'

class TestPlane < Minitest::Test
  def test_the_normal_of_a_plane_is_constant_everywhere
    plane = RayTracer::Plane.new
    normal1 = plane.local_normal_at(local_point: RayTracer::Point.origin)
    normal2 = plane.local_normal_at(local_point: RayTracer::Point.new(10, 0, -10))
    normal3 = plane.local_normal_at(local_point: RayTracer::Point.new(-5, 0, 150))

    assert_equal RayTracer::Vector.new(0, 1, 0), normal1
    assert_equal RayTracer::Vector.new(0, 1, 0), normal2
    assert_equal RayTracer::Vector.new(0, 1, 0), normal3
  end

  def test_intersecting_with_a_ray_parallel_to_the_plane
    plane = RayTracer::Plane.new
    origin = RayTracer::Point.new(0, 10, 0)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersections = plane.local_intersect_with(local_ray: ray)

    assert_predicate intersections, :empty?
  end

  def test_intersecting_with_a_coplanar_ray
    plane = RayTracer::Plane.new
    origin = RayTracer::Point.origin
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersections = plane.local_intersect_with(local_ray: ray)

    assert_predicate intersections, :empty?
  end

  def test_intersecting_with_a_ray_from_above
    plane = RayTracer::Plane.new
    origin = RayTracer::Point.new(0, 1, 0)
    direction = RayTracer::Vector.new(0, -1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersections = plane.local_intersect_with(local_ray: ray)

    assert_equal 1, intersections.count
    assert_equal 1, intersections[0].t
    assert_equal plane, intersections[0].object
  end

  def test_intersecting_with_a_ray_from_below
    plane = RayTracer::Plane.new
    origin = RayTracer::Point.new(0, -1, 0)
    direction = RayTracer::Vector.new(0, 1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)

    intersections = plane.local_intersect_with(local_ray: ray)

    assert_equal 1, intersections.count
    assert_equal 1, intersections[0].t
    assert_equal plane, intersections[0].object
  end
end
