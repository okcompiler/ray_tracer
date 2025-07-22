# frozen_string_literal: true

require_relative '../test_helper'

class TestPoint < Minitest::Test
  def test_a_point_has_an_x_component
    point = RayTracer::Point.new(4.3, -4.2, 3.1)

    assert_in_delta 4.3, point.x, DELTA
  end

  def test_a_point_has_a_y_component
    point = RayTracer::Point.new(4.3, -4.2, 3.1)

    assert_in_delta(-4.2, point.y, DELTA)
  end

  def test_a_point_has_a_z_component
    point = RayTracer::Point.new(4.3, -4.2, 3.1)

    assert_in_delta 3.1, point.z, DELTA
  end

  def test_a_point_has_a_w_component
    point = RayTracer::Point.new(4.3, -4.2, 3.1)

    assert_in_delta 1.0, point.w, DELTA
  end

  def test_a_point_is_a_tuple
    point = RayTracer::Point.new(4.3, -4.2, 3.1)

    assert_instance_of RayTracer::Point, point
    refute_instance_of RayTracer::Vector, point
  end

  def test_two_duplicate_points_are_equal
    tuple1 = RayTracer::Point.new(4.3, -4.2, 3.1)
    tuple2 = RayTracer::Point.new(4.3, -4.2, 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_different_points_are_not_equal
    tuple1 = RayTracer::Point.new(4.3, -4.2, 3.1)
    tuple2 = RayTracer::Point.new(0.0, -4.2, 3.1)

    refute_equal tuple1, tuple2
  end

  def test_a_point_and_a_vector_are_not_equal
    tuple1 = RayTracer::Point.new(4.3, -4.2, 3.1)
    tuple2 = RayTracer::Vector.new(4.3, -4.2, 3.1)

    refute_equal tuple1, tuple2
  end

  def test_creating_a_point_at_the_origin
    assert_equal RayTracer::Point.new(0, 0, 0), RayTracer::Point.origin
  end
end
