# frozen_string_literal: true

require_relative '../test_helper'

class TestVectorOperations < Minitest::Test
  def test_adding_two_vectors
    vector1 = RayTracer::Vector.new(-2, 3, 1)
    vector2 = RayTracer::Vector.new(1, 1, 1)

    result = vector1 + vector2

    assert_equal result, RayTracer::Vector.new(-1, 4, 2)
  end

  def test_adding_a_point_to_a_vector
    point = RayTracer::Point.new(3, -2, 5)
    vector = RayTracer::Vector.new(-2, 3, 1)

    result = vector + point

    assert_equal result, RayTracer::Point.new(1, 1, 6)
  end

  def test_adding_other_object_to_vector
    vector = RayTracer::Vector.new(-2, 3, 1)

    assert_raises(TypeError) { vector + 1 }
  end

  def test_subtracting_two_vectors
    vector1 = RayTracer::Vector.new(3, 2, 1)
    vector2 = RayTracer::Vector.new(5, 6, 7)

    result = vector1 - vector2

    assert_equal result, RayTracer::Vector.new(-2, -4, -6)
  end

  def test_subtracting_a_point_from_a_vector
    point = RayTracer::Point.new(3, 2, 1)
    vector = RayTracer::Vector.new(5, 6, 7)

    assert_raises(TypeError) { vector - point }
  end

  def test_subtracting_other_object_from_vector
    vector = RayTracer::Vector.new(5, 6, 7)

    assert_raises(TypeError) { vector - 1 }
  end

  def test_subtracting_a_vector_from_the_zero_vector
    zero_vector = RayTracer::Vector.new(0, 0, 0)
    vector = RayTracer::Vector.new(1, -2, 3)

    result = zero_vector - vector

    assert_equal result, RayTracer::Vector.new(-1, 2, -3)
  end

  def test_negating_a_vector
    vector = RayTracer::Vector.new(1, -2, 3, -4)

    assert_equal(-vector, RayTracer::Vector.new(-1, 2, -3, 4))
  end

  def test_multiplying_a_vector_by_a_scalar
    vector = RayTracer::Vector.new(1, -2, 3, -4)
    scalar = 3.5

    assert_equal vector * scalar, RayTracer::Vector.new(3.5, -7, 10.5, -14)
  end

  def test_multiplying_a_scalar_by_a_vector
    vector = RayTracer::Vector.new(1, -2, 3, -4)
    scalar = 3.5

    assert_equal scalar * vector, RayTracer::Vector.new(3.5, -7, 10.5, -14)
  end

  def test_dividing_a_vector_by_a_scalar
    vector = RayTracer::Vector.new(1, -2, 3, -4)
    scalar = 2

    assert_equal vector / scalar, RayTracer::Vector.new(0.5, -1, 1.5, -2)
  end

  def test_magnitude_of_a_vector1
    assert_equal 1, RayTracer::Vector.new(1, 0, 0).magnitude
  end

  def test_magnitude_of_a_vector2
    assert_equal 1, RayTracer::Vector.new(0, 1, 0).magnitude
  end

  def test_magnitude_of_a_vector3
    assert_equal 1, RayTracer::Vector.new(0, 0, 1).magnitude
  end

  def test_magnitude_of_a_vector4
    assert_equal RayTracer::Vector.new(1, 2, 3).magnitude, Math.sqrt(14)
  end

  def test_magnitude_of_a_vector5
    assert_equal RayTracer::Vector.new(-1, -2, -3).magnitude, Math.sqrt(14)
  end

  def test_normalizing_a_vector1
    assert_equal RayTracer::Vector.new(4, 0, 0).normalize, RayTracer::Vector.new(1, 0, 0)
  end

  def test_normalizing_a_vector2
    result = RayTracer::Vector.new(1, 2, 3).normalize
    num = Math.sqrt(14)

    assert_equal result, RayTracer::Vector.new(1 / num, 2 / num, 3 / num)
  end

  def test_magnitude_of_a_normalized_vector
    vector = RayTracer::Vector.new(1, 2, 3)

    assert_equal 1, vector.normalize.magnitude
  end

  def test_dot_product
    vector1 = RayTracer::Vector.new(1, 2, 3)
    vector2 = RayTracer::Vector.new(2, 3, 4)

    assert_equal 20, vector1.dot(vector2)
  end

  def test_cross_product
    vector1 = RayTracer::Vector.new(1, 2, 3)
    vector2 = RayTracer::Vector.new(2, 3, 4)

    assert_equal vector1.cross(vector2), RayTracer::Vector.new(-1, 2, -1)
    assert_equal vector2.cross(vector1), RayTracer::Vector.new(1, -2, 1)
  end
end
