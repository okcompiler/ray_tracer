# frozen_string_literal: true

require_relative '../test_helper'

class TupleCharacteristicsTest < Minitest::Test
  DELTA = Float::EPSILON

  # Points
  def test_a_point_has_an_x_component
    point = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta point.x, 4.3, DELTA
  end

  def test_a_point_has_a_y_component
    point = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta point.y, -4.2, DELTA
  end

  def test_a_point_has_a_z_component
    point = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta point.z, 3.1, DELTA
  end

  def test_a_point_has_a_w_component
    point = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta point.w, 1.0, DELTA
  end

  def test_a_point_is_a_tuple
    point = RayTracer::Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_instance_of RayTracer::Point, point
    refute_instance_of RayTracer::Vector, point
  end

  # Vectors
  def test_a_vector_has_an_x_component
    vector = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta vector.x, 4.3, DELTA
  end

  def test_a_vector_has_a_y_component
    vector = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta vector.y, -4.2, DELTA
  end

  def test_a_vector_has_a_z_component
    vector = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta vector.z, 3.1, DELTA
  end

  def test_a_vector_has_a_w_component
    vector = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta vector.w, 0.0, DELTA
  end

  def test_a_vector_is_a_tuple
    vector = RayTracer::Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_instance_of RayTracer::Vector, vector
    refute_instance_of RayTracer::Point, vector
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

  # Colors
  def test_a_color_has_a_red_component
    color = RayTracer::Color.new(red: -0.5, green: 0.4, blue: 1.7)

    assert_in_delta color.red, -0.5, DELTA
  end

  def test_a_color_has_a_green_component
    color = RayTracer::Color.new(red: -0.5, green: 0.4, blue: 1.7)

    assert_in_delta color.green, 0.4, DELTA
  end

  def test_a_color_has_a_blue_component
    color = RayTracer::Color.new(red: -0.5, green: 0.4, blue: 1.7)

    assert_in_delta color.blue, 1.7, DELTA
  end
end
