# frozen_string_literal: true

require_relative '../test_helper'

class TupleOperationsTest < Minitest::Test
  def test_adding_a_vector_to_a_point
    point = RayTracer::Point.new(x: 3, y: -2, z: 5)
    vector = RayTracer::Vector.new(x: -2, y: 3, z: 1)

    result = point + vector

    assert_equal result, RayTracer::Point.new(x: 1, y: 1, z: 6)
  end

  def test_adding_two_points
    point1 = RayTracer::Point.new(x: 3, y: -2, z: 5)
    point2 = RayTracer::Point.new(x: 3, y: -2, z: 5)

    assert_raises(TypeError) { point1 + point2 }
  end

  def test_adding_other_object_to_point
    point = RayTracer::Point.new(x: 3, y: -2, z: 5)

    assert_raises(TypeError) { point + 1 }
  end

  def test_adding_two_vectors
    vector1 = RayTracer::Vector.new(x: -2, y: 3, z: 1)
    vector2 = RayTracer::Vector.new(x: 1, y: 1, z: 1)

    result = vector1 + vector2

    assert_equal result, RayTracer::Vector.new(x: -1, y: 4, z: 2)
  end

  def test_adding_a_point_to_a_vector
    point = RayTracer::Point.new(x: 3, y: -2, z: 5)
    vector = RayTracer::Vector.new(x: -2, y: 3, z: 1)

    result = vector + point

    assert_equal result, RayTracer::Point.new(x: 1, y: 1, z: 6)
  end

  def test_adding_other_object_to_vector
    vector = RayTracer::Vector.new(x: -2, y: 3, z: 1)

    assert_raises(TypeError) { vector + 1 }
  end

  def test_subtracting_two_points
    point1 = RayTracer::Point.new(x: 3, y: 2, z: 1)
    point2 = RayTracer::Point.new(x: 5, y: 6, z: 7)

    result = point1 - point2

    assert_equal result, RayTracer::Vector.new(x: -2, y: -4, z: -6)
  end

  def test_subtracting_a_vector_from_a_point
    point = RayTracer::Point.new(x: 3, y: 2, z: 1)
    vector = RayTracer::Vector.new(x: 5, y: 6, z: 7)

    result = point - vector

    assert_equal result, RayTracer::Point.new(x: -2, y: -4, z: -6)
  end

  def test_subtracting_two_vectors
    vector1 = RayTracer::Vector.new(x: 3, y: 2, z: 1)
    vector2 = RayTracer::Vector.new(x: 5, y: 6, z: 7)

    result = vector1 - vector2

    assert_equal result, RayTracer::Vector.new(x: -2, y: -4, z: -6)
  end

  def test_subtracting_a_point_from_a_vector
    point = RayTracer::Point.new(x: 3, y: 2, z: 1)
    vector = RayTracer::Vector.new(x: 5, y: 6, z: 7)

    assert_raises(TypeError) { vector - point }
  end

  def test_subtracting_other_object_from_point
    point = RayTracer::Point.new(x: 3, y: 2, z: 1)

    assert_raises(TypeError) { point - 1 }
  end

  def test_subtracting_other_object_from_vector
    vector = RayTracer::Vector.new(x: 5, y: 6, z: 7)

    assert_raises(TypeError) { vector - 1 }
  end

  def test_subtracting_a_vector_from_the_zero_vector
    zero_vector = RayTracer::Vector.new(x: 0, y: 0, z: 0)
    vector = RayTracer::Vector.new(x: 1, y: -2, z: 3)

    result = zero_vector - vector

    assert_equal result, RayTracer::Vector.new(x: -1, y: 2, z: -3)
  end

  def test_negating_a_point
    point = RayTracer::Point.new(x: 1, y: -2, z: 3, w: -4)

    assert_equal(-point, RayTracer::Point.new(x: -1, y: 2, z: -3, w: 4))
  end

  def test_negating_a_vector
    vector = RayTracer::Vector.new(x: 1, y: -2, z: 3, w: -4)

    assert_equal(-vector, RayTracer::Vector.new(x: -1, y: 2, z: -3, w: 4))
  end

  def test_multiplying_a_tuple_by_a_scalar
    tuple = RayTracer::Vector.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 3.5

    assert_equal tuple * scalar, RayTracer::Vector.new(x: 3.5, y: -7, z: 10.5, w: -14)
  end

  def test_multiplying_a_tuple_by_a_fraction
    tuple = RayTracer::Point.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 0.5

    assert_equal tuple * scalar, RayTracer::Point.new(x: 0.5, y: -1, z: 1.5, w: -2)
  end

  def test_multiplying_a_scalar_by_a_vector
    vector = RayTracer::Vector.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 3.5

    assert_equal scalar * vector, RayTracer::Vector.new(x: 3.5, y: -7, z: 10.5, w: -14)
  end

  def test_multiplying_a_scalar_by_a_point
    point = RayTracer::Point.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 3.5

    assert_equal scalar * point, RayTracer::Point.new(x: 3.5, y: -7, z: 10.5, w: -14)
  end

  def test_dividing_a_point_by_a_scalar
    point = RayTracer::Point.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 2

    assert_equal point / scalar, RayTracer::Point.new(x: 0.5, y: -1, z: 1.5, w: -2)
  end

  def test_dividing_a_vector_by_a_scalar
    vector = RayTracer::Vector.new(x: 1, y: -2, z: 3, w: -4)
    scalar = 2

    assert_equal vector / scalar, RayTracer::Vector.new(x: 0.5, y: -1, z: 1.5, w: -2)
  end

  def test_magnitude_of_a_vector1
    assert_equal 1, RayTracer::Vector.new(x: 1).magnitude
  end

  def test_magnitude_of_a_vector2
    assert_equal 1, RayTracer::Vector.new(y: 1).magnitude
  end

  def test_magnitude_of_a_vector3
    assert_equal 1, RayTracer::Vector.new(z: 1).magnitude
  end

  def test_magnitude_of_a_vector4
    assert_equal RayTracer::Vector.new(x: 1, y: 2, z: 3).magnitude, Math.sqrt(14)
  end

  def test_magnitude_of_a_vector5
    assert_equal RayTracer::Vector.new(x: -1, y: -2, z: -3).magnitude, Math.sqrt(14)
  end

  def test_normalizing_a_vector1
    assert_equal RayTracer::Vector.new(x: 4).normalize, RayTracer::Vector.new(x: 1)
  end

  def test_normalizing_a_vector2
    result = RayTracer::Vector.new(x: 1, y: 2, z: 3).normalize
    num = Math.sqrt(14)

    assert_equal result, RayTracer::Vector.new(x: 1 / num, y: 2 / num, z: 3 / num)
  end

  def test_magnitude_of_a_normalized_vector
    vector = RayTracer::Vector.new(x: 1, y: 2, z: 3)

    assert_equal 1, vector.normalize.magnitude
  end

  def test_dot_product
    vector1 = RayTracer::Vector.new(x: 1, y: 2, z: 3)
    vector2 = RayTracer::Vector.new(x: 2, y: 3, z: 4)

    assert_equal 20, vector1.dot(vector2)
  end

  def test_cross_product
    vector1 = RayTracer::Vector.new(x: 1, y: 2, z: 3)
    vector2 = RayTracer::Vector.new(x: 2, y: 3, z: 4)

    assert_equal vector1.cross(vector2), RayTracer::Vector.new(x: -1, y: 2, z: -1)
    assert_equal vector2.cross(vector1), RayTracer::Vector.new(x: 1, y: -2, z: 1)
  end

  # Colors
  def test_adding_two_colors
    color1 = RayTracer::Color.new(red: 0.9, green: 0.6, blue: 0.75)
    color2 = RayTracer::Color.new(red: 0.7, green: 0.1, blue: 0.25)

    assert_equal color1 + color2, RayTracer::Color.new(red: 1.6, green: 0.7, blue: 1.0)
  end

  def test_adding_color_and_another_object
    color = RayTracer::Color.new
    vector = RayTracer::Vector.new

    assert_raises(TypeError) { color + vector }
  end

  def test_substracting_two_colors
    color1 = RayTracer::Color.new(red: 0.9, green: 0.6, blue: 0.75)
    color2 = RayTracer::Color.new(red: 0.7, green: 0.1, blue: 0.25)

    assert_equal color1 - color2, RayTracer::Color.new(red: 0.2, green: 0.5, blue: 0.5)
  end

  def test_substracting_other_object_from_color
    color = RayTracer::Color.new
    vector = RayTracer::Vector.new

    assert_raises(TypeError) { color - vector }
  end

  def test_multiplying_a_color_by_a_scalar
    color = RayTracer::Color.new(red: 0.2, green: 0.3, blue: 0.4)
    scalar = 2

    assert_equal color * scalar, RayTracer::Color.new(red: 0.4, green: 0.6, blue: 0.8)
  end

  def test_multiplying_a_scalar_by_a_color
    color = RayTracer::Color.new(red: 0.2, green: 0.3, blue: 0.4)
    scalar = 2

    assert_equal scalar * color, RayTracer::Color.new(red: 0.4, green: 0.6, blue: 0.8)
  end

  def test_multiplying_two_colors
    color1 = RayTracer::Color.new(red: 1, green: 0.2, blue: 0.4)
    color2 = RayTracer::Color.new(red: 0.9, green: 1, blue: 0.1)

    assert_equal color1 * color2, RayTracer::Color.new(red: 0.9, green: 0.2, blue: 0.04)
  end

  def test_multiplying_a_color_by_another_object
    color = RayTracer::Color.new
    vector = RayTracer::Vector.new

    assert_raises(TypeError) { color * vector }
  end
end
