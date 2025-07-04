# frozen_string_literal: true

require_relative '../test_helper'

class TupleCharacteristicsTest < Minitest::Test
  DELTA = Float::EPSILON

  # Points
  def test_a_point_has_an_x_component
    a = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.x, 4.3, DELTA
  end

  def test_a_point_has_a_y_component
    a = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.y, -4.2, DELTA
  end

  def test_a_point_has_a_z_component
    a = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.z, 3.1, DELTA
  end

  def test_a_point_has_a_w_component
    a = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.w, 1.0, DELTA
  end

  def test_a_point_is_a_tuple
    a = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_instance_of RayTracer::Point, a
    refute_instance_of RayTracer::Vector, a
  end

  # Vectors
  def test_a_vector_has_an_x_component
    a = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.x, 4.3, DELTA
  end

  def test_a_vector_has_a_y_component
    a = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.y, -4.2, DELTA
  end

  def test_a_vector_has_a_z_component
    a = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.z, 3.1, DELTA
  end

  def test_a_vector_has_a_w_component
    a = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.w, 0.0, DELTA
  end

  def test_a_vector_is_a_tuple
    a = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_instance_of RayTracer::Vector, a
    refute_instance_of RayTracer::Point, a
  end

  def test_two_duplicate_points_are_equal
    tuple1 = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_duplicate_vectors_are_equal
    tuple1 = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_different_points_are_not_equal
    tuple1 = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = RayTracer::Point.new(x: 0.0, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end

  def test_two_different_vectors_are_not_equal
    tuple1 = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = RayTracer::Vector.new(x: 0.0, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end

  def test_a_point_and_a_vector_are_not_equal
    tuple1 = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end
end
