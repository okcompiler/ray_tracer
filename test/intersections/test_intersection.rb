# frozen_string_literal: true

require 'test_helper'

class TestIntersection < Minitest::Test
  include Math

  def test_an_intersection_encapsulates_time_and_object
    sphere = RayTracer::Sphere.new

    intersection = RayTracer::Intersection.new(t: 3.5, object: sphere)

    assert_in_delta 3.5, intersection.t, DELTA
    assert_equal sphere, intersection.object
  end

  def test_an_intersection_originally_does_not_belong_to_an_intersections_instance
    sphere = RayTracer::Sphere.new

    intersection = RayTracer::Intersection.new(t: 3.5, object: sphere)

    assert_nil intersection.intersections
  end

  def test_precomputing_the_state_of_an_intersection
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new
    intersection = RayTracer::Intersection.new(t: 4, object: sphere)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)

    assert_instance_of RayTracer::Intersection::Computations, computations
    assert_equal intersection.t, computations.t
    assert_equal intersection.object, computations.object
    assert_equal RayTracer::Point.new(0, 0, -1), computations.point
    assert_equal RayTracer::Vector.new(0, 0, -1), computations.eye_vector
    assert_equal RayTracer::Vector.new(0, 0, -1), computations.normal_vector
    assert_equal computations, intersection.computations
    assert_equal intersection, computations.intersection
  end

  def test_precomputing_an_external_hit
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new
    intersection = RayTracer::Intersection.new(t: 4, object: sphere)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)

    refute computations.inside
  end

  def test_precomputing_an_internal_hit
    origin = RayTracer::Point.new(0, 0, 0)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new
    intersection = RayTracer::Intersection.new(t: 1, object: sphere)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)

    assert_equal RayTracer::Point.new(0, 0, 1), computations.point
    assert_equal RayTracer::Vector.new(0, 0, -1), computations.eye_vector
    assert_equal RayTracer::Vector.new(0, 0, -1), computations.normal_vector
    assert computations.inside
  end

  def test_precomputing_an_over_point_offset_for_a_hit_to_prevent_self_shadowing
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.new
    sphere.transform = RayTracer::Matrix.translation(z: 1)
    intersection = RayTracer::Intersection.new(t: 5, object: sphere)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)

    assert_operator(-RayTracer::FloatUtils::DELTA / 2, :>, computations.over_point.z)
    assert_operator(computations.point.z, :>, computations.over_point.z)
  end

  def test_precomputing_the_reflection_vector
    shape = RayTracer::Plane.new
    origin = RayTracer::Point.new(0, 1, -1)
    direction = RayTracer::Vector.new(0, -sqrt(2) / 2, sqrt(2) / 2)
    ray = RayTracer::Ray.new(origin:, direction:)
    intersection = RayTracer::Intersection.new(t: sqrt(2), object: shape)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)

    assert_equal RayTracer::Vector.new(0, sqrt(2) / 2, sqrt(2) / 2), computations.reflect_vector
  end

  def test_the_under_point_is_offset_below_the_surface
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    sphere = RayTracer::Sphere.glass
    sphere.transform = RayTracer::Matrix.translation(z: 1)
    intersection = RayTracer::Intersection.new(t: 5, object: sphere)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)

    assert_operator RayTracer::FloatUtils::DELTA / 2, :<, computations.under_point.z
    assert_operator computations.point.z, :<, computations.under_point.z
  end

  def test_the_schlick_approximation_under_total_internal_reflection
    sphere = RayTracer::Sphere.glass
    origin = RayTracer::Point.new(0, 0, sqrt(2) / 2)
    direction = RayTracer::Vector.new(0, 1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)
    i1 = RayTracer::Intersection.new(t: -sqrt(2) / 2, object: sphere)
    i2 = RayTracer::Intersection.new(t: sqrt(2) / 2, object: sphere)
    RayTracer::Intersections.new(i1, i2)

    computations = i2.prepare_computations(ray:)
    reflectance = computations.schlick

    assert_in_delta 1.0, reflectance, DELTA
  end

  def test_the_schlick_approximation_with_a_perpendicular_viewing_angle
    sphere = RayTracer::Sphere.glass
    origin = RayTracer::Point.origin
    direction = RayTracer::Vector.new(0, 1, 0)
    ray = RayTracer::Ray.new(origin:, direction:)
    i1 = RayTracer::Intersection.new(t: -1, object: sphere)
    i2 = RayTracer::Intersection.new(t: 1, object: sphere)
    RayTracer::Intersections.new(i1, i2)

    computations = i2.prepare_computations(ray:)
    reflectance = computations.schlick

    assert_in_delta 0.04, reflectance, DELTA
  end

  def test_the_schlick_approximation_with_a_small_angle_and_n2_greater_than_n1
    sphere = RayTracer::Sphere.glass
    origin = RayTracer::Point.new(0, 0.99, -2)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    intersection = RayTracer::Intersection.new(t: 1.8589, object: sphere)
    RayTracer::Intersections.new(intersection)

    computations = intersection.prepare_computations(ray:)
    reflectance = computations.schlick

    assert_in_delta 0.48873, reflectance, DELTA
  end
end
