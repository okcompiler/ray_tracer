# frozen_string_literal: true

require_relative '../test_helper'

class TestIntersection < Minitest::Test
  def test_an_intersection_encapsulates_time_and_object
    sphere = RayTracer::Sphere.new

    intersection = RayTracer::Intersection.new(t: 3.5, object: sphere)

    assert_in_delta 3.5, intersection.t, DELTA
    assert_equal sphere, intersection.object
  end
end
