# frozen_string_literal: true

require_relative '../test_helper'

class TestIntersections < Minitest::Test
  def test_aggregating_intersections
    sphere = RayTracer::Sphere.new
    intersection1 = RayTracer::Intersection.new(t: 1, object: sphere)
    intersection2 = RayTracer::Intersection.new(t: 2, object: sphere)

    intersections = RayTracer::Intersections.new(intersection1, intersection2)

    assert_equal 2, intersections.count
    assert_equal 1, intersections[0].t
    assert_equal 2, intersections[1].t
  end

  def test_non_mutating_sort
    intersection1 = RayTracer::Intersection.new(t: 5, object: [])
    intersection2 = RayTracer::Intersection.new(t: -5, object: [])
    intersection3 = RayTracer::Intersection.new(t: 0, object: [])

    unsorted = RayTracer::Intersections.new(intersection1, intersection2, intersection3)

    sorted = unsorted.sort

    assert_instance_of RayTracer::Intersections, sorted
    refute_same sorted, unsorted
    assert_equal intersection2, sorted[0]
    assert_equal intersection3, sorted[1]
    assert_equal intersection1, sorted[2]
  end

  def test_mutating_sort
    intersection1 = RayTracer::Intersection.new(t: 5, object: [])
    intersection2 = RayTracer::Intersection.new(t: -5, object: [])
    intersection3 = RayTracer::Intersection.new(t: 0, object: [])

    unsorted = RayTracer::Intersections.new(intersection1, intersection2, intersection3)

    sorted = unsorted.sort!

    assert_instance_of RayTracer::Intersections, sorted
    assert_same sorted, unsorted
    assert_equal intersection2, sorted[0]
    assert_equal intersection3, sorted[1]
    assert_equal intersection1, sorted[2]
  end

  def test_hit_when_all_intersections_have_postiive_t
    sphere = RayTracer::Sphere.new
    intersection1 = RayTracer::Intersection.new(t: 1, object: sphere)
    intersection2 = RayTracer::Intersection.new(t: 2, object: sphere)

    intersections = RayTracer::Intersections.new(intersection2, intersection1)

    assert_equal intersection1, intersections.hit
  end

  def test_hit_when_some_intersections_have_negative_t
    sphere = RayTracer::Sphere.new
    intersection1 = RayTracer::Intersection.new(t: -1, object: sphere)
    intersection2 = RayTracer::Intersection.new(t: 1, object: sphere)

    intersections = RayTracer::Intersections.new(intersection2, intersection1)

    assert_equal intersection2, intersections.hit
  end

  def test_hit_when_all_intersections_have_negative_t
    sphere = RayTracer::Sphere.new
    intersection1 = RayTracer::Intersection.new(t: -2, object: sphere)
    intersection2 = RayTracer::Intersection.new(t: -1, object: sphere)

    intersections = RayTracer::Intersections.new(intersection2, intersection1)

    assert_nil intersections.hit
  end

  def test_hit_is_always_the_lowest_non_negative_intersection
    sphere = RayTracer::Sphere.new
    intersection1 = RayTracer::Intersection.new(t: 5, object: sphere)
    intersection2 = RayTracer::Intersection.new(t: 7, object: sphere)
    intersection3 = RayTracer::Intersection.new(t: -3, object: sphere)
    intersection4 = RayTracer::Intersection.new(t: 2, object: sphere)

    intersections = RayTracer::Intersections.new(intersection1, intersection2, intersection3, intersection4)

    assert_equal intersection4, intersections.hit
  end
end
