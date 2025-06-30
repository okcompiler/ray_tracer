# frozen_string_literal: true

require 'minitest/autorun'
require 'minitest/rg'
require_relative '../lib/ray_tracer'

class TupleCharacteristicsTest < Minitest::Test
  DELTA = Float::EPSILON

  def test_a_point_has_an_x_component
    a = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.x, 4.3, DELTA
  end

  def test_a_point_has_a_y_component
    a = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.y, -4.2, DELTA
  end

  def test_a_point_has_a_z_component
    a = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.z, 3.1, DELTA
  end

  def test_a_point_has_a_w_component
    a = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.w, 1.0, DELTA
  end

  def test_a_point_is_a_tuple
    a = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_instance_of Point, a
    refute_instance_of Vector, a
  end

  def test_a_vector_has_an_x_component
    a = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.x, 4.3, DELTA
  end

  def test_a_vector_has_a_y_component
    a = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.y, -4.2, DELTA
  end

  def test_a_vector_has_a_z_component
    a = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.z, 3.1, DELTA
  end

  def test_a_vector_has_a_w_component
    a = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.w, 0.0, DELTA
  end

  def test_a_vector_is_a_tuple
    a = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_instance_of Vector, a
    refute_instance_of Point, a
  end

  def test_two_duplicate_points_are_equal
    tuple1 = Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_duplicate_vectors_are_equal
    tuple1 = Vector.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_different_points_are_not_equal
    tuple1 = Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Point.new(x: 0.0, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end

  def test_two_different_vectors_are_not_equal
    tuple1 = Vector.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Vector.new(x: 0.0, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end

  def test_a_point_and_a_vector_are_not_equal
    tuple1 = Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end
end

class TupleOperationsTest < Minitest::Test
  def test_adding_a_vector_to_a_point
    point = Point.new(x: 3, y: -2, z: 5)
    vector = Vector.new(x: -2, y: 3, z: 1)

    result = point + vector

    assert_equal result, Point.new(x: 1, y: 1, z: 6)
  end

  def test_adding_two_points
    point1 = Point.new(x: 3, y: -2, z: 5)
    point2 = Point.new(x: 3, y: -2, z: 5)

    assert_raises(TypeError) { point1 + point2 }
  end

  def test_adding_other_object_to_point
    point = Point.new(x: 3, y: -2, z: 5)

    assert_raises(TypeError) { point + 1 }
  end

  def test_adding_two_vectors
    vector1 = Vector.new(x: -2, y: 3, z: 1)
    vector2 = Vector.new(x: 1, y: 1, z: 1)

    result = vector1 + vector2

    assert_equal result, Vector.new(x: -1, y: 4, z: 2)
  end

  def test_adding_a_point_to_a_vector
    point = Point.new(x: 3, y: -2, z: 5)
    vector = Vector.new(x: -2, y: 3, z: 1)

    result = vector + point

    assert_equal result, Point.new(x: 1, y: 1, z: 6)
  end

  def test_adding_other_object_to_vector
    vector = Vector.new(x: -2, y: 3, z: 1)

    assert_raises(TypeError) { vector + 1 }
  end

  def test_subtracting_two_points
    point1 = Point.new(x: 3, y: 2, z: 1)
    point2 = Point.new(x: 5, y: 6, z: 7)

    result = point1 - point2

    assert_equal result, Vector.new(x: -2, y: -4, z: -6)
  end

  def test_subtracting_a_vector_from_a_point
    point = Point.new(x: 3, y: 2, z: 1)
    vector = Vector.new(x: 5, y: 6, z: 7)

    result = point - vector

    assert_equal result, Point.new(x: -2, y: -4, z: -6)
  end

  def test_subtracting_two_vectors
    vector1 = Vector.new(x: 3, y: 2, z: 1)
    vector2 = Vector.new(x: 5, y: 6, z: 7)

    result = vector1 - vector2

    assert_equal result, Vector.new(x: -2, y: -4, z: -6)
  end

  def test_subtracting_a_point_from_a_vector
    point = Point.new(x: 3, y: 2, z: 1)
    vector = Vector.new(x: 5, y: 6, z: 7)

    assert_raises(TypeError) { vector - point }
  end

  def test_subtracting_other_object_from_point
    point = Point.new(x: 3, y: 2, z: 1)

    assert_raises(TypeError) { point - 1 }
  end

  def test_subtracting_other_object_from_vector
    vector = Vector.new(x: 5, y: 6, z: 7)

    assert_raises(TypeError) { vector - 1 }
  end

  def test_subtracting_a_vector_from_the_zero_vector
    zero_vector = Vector.new(x: 0, y: 0, z: 0)
    vector = Vector.new(x: 1, y: -2, z: 3)

    result = zero_vector - vector

    assert_equal result, Vector.new(x: -1, y: 2, z: -3)
  end

  def test_negating_a_tuple
    tuple = Point.new(x: 1, y: -2, z: 3, w: -4)

    assert_equal(-tuple, Point.new(x: -1, y: 2, z: -3, w: 4))
  end

  def test_multiplying_a_tuple_by_a_scalar
    tuple = Vector.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 3.5

    assert_equal tuple * scalar, Vector.new(x: 3.5, y: -7, z: 10.5, w: -14)
  end

  def test_multiplying_a_tuple_by_a_fraction
    tuple = Point.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 0.5

    assert_equal tuple * scalar, Point.new(x: 0.5, y: -1, z: 1.5, w: -2)
  end

  def test_multiplying_a_scalar_by_a_tuple
    tuple = Vector.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 3.5

    assert_equal scalar * tuple, Vector.new(x: 3.5, y: -7, z: 10.5, w: -14)
  end

  def test_dividing_a_tuple_by_a_scalar
    tuple = Point.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 2

    assert_equal tuple / scalar, Point.new(x: 0.5, y: -1, z: 1.5, w: -2)
  end

  def test_magnitude_of_a_vector1
    assert_equal 1, Vector.new(x: 1).magnitude
  end

  def test_magnitude_of_a_vector2
    assert_equal 1, Vector.new(y: 1).magnitude
  end

  def test_magnitude_of_a_vector3
    assert_equal 1, Vector.new(z: 1).magnitude
  end

  def test_magnitude_of_a_vector4
    assert_equal Vector.new(x: 1, y: 2, z: 3).magnitude, Math.sqrt(14)
  end

  def test_magnitude_of_a_vector5
    assert_equal Vector.new(x: -1, y: -2, z: -3).magnitude, Math.sqrt(14)
  end

  def test_normalizing_a_vector1
    assert_equal Vector.new(x: 4).normalize, Vector.new(x: 1)
  end

  def test_normalizing_a_vector2
    result = Vector.new(x: 1, y: 2, z: 3).normalize
    num = Math.sqrt(14)

    assert_equal result, Vector.new(x: 1 / num, y: 2 / num, z: 3 / num)
  end

  def test_magnitude_of_a_normalized_vector
    vector = Vector.new(x: 1, y: 2, z: 3)

    assert_equal 1, vector.normalize.magnitude
  end

  def test_dot_product
    vector1 = Vector.new(x: 1, y: 2, z: 3)
    vector2 = Vector.new(x: 2, y: 3, z: 4)

    assert_equal 20, vector1.dot(vector2)
  end

  def test_cross_product
    vector1 = Vector.new(x: 1, y: 2, z: 3)
    vector2 = Vector.new(x: 2, y: 3, z: 4)

    assert_equal vector1.cross(vector2), Vector.new(x: -1, y: 2, z: -1)
    assert_equal vector2.cross(vector1), Vector.new(x: 1, y: -2, z: 1)
  end
end
