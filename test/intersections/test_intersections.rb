# frozen_string_literal: true

require 'test_helper'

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

  def test_during_instantiation_each_intersection_is_associated_with_the_intersections_instance
    sphere = RayTracer::Sphere.new
    intersection1 = RayTracer::Intersection.new(t: 1, object: sphere)
    intersection2 = RayTracer::Intersection.new(t: 2, object: sphere)

    intersections = RayTracer::Intersections.new(intersection1, intersection2)

    intersections.each do |intersection|
      assert_same intersections, intersection.intersections
    end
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

  def test_finding_n1_and_n2_at_various_intersections
    sphere1 = RayTracer::Sphere.glass
    sphere1.transform = RayTracer::Matrix.scaling(x: 2, y: 2, z: 2)
    sphere1.material.refractive_index = 1.5

    sphere2 = RayTracer::Sphere.glass
    sphere2.transform = RayTracer::Matrix.translation(z: -0.25)
    sphere2.material.refractive_index = 2.0

    sphere3 = RayTracer::Sphere.glass
    sphere3.transform = RayTracer::Matrix.translation(z: 0.25)
    sphere3.material.refractive_index = 2.5

    ray = RayTracer::Ray.new(origin: RayTracer::Point.new(0, 0, -4), direction: RayTracer::Vector.new(0, 0, 1))

    i1 = RayTracer::Intersection.new(t: 2,    object: sphere1)
    i2 = RayTracer::Intersection.new(t: 2.75, object: sphere2)
    i3 = RayTracer::Intersection.new(t: 3.25, object: sphere3)
    i4 = RayTracer::Intersection.new(t: 4.75, object: sphere2)
    i5 = RayTracer::Intersection.new(t: 5.25, object: sphere3)
    i6 = RayTracer::Intersection.new(t: 6,    object: sphere1)

    intersections = RayTracer::Intersections.new(i1, i2, i3, i4, i5, i6)

    [
      { index: 0, n1: 1.0, n2: 1.5 },
      { index: 1, n1: 1.5, n2: 2.0 },
      { index: 2, n1: 2.0, n2: 2.5 },
      { index: 3, n1: 2.5, n2: 2.5 },
      { index: 4, n1: 2.5, n2: 1.5 },
      { index: 5, n1: 1.5, n2: 1.0 }
    ].each do |test_case|
      computations = intersections[test_case[:index]].prepare_computations(ray:)

      assert_equal test_case[:n1], computations.n1
      assert_equal test_case[:n2], computations.n2
    end
  end
end
