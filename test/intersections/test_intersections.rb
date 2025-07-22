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
end
