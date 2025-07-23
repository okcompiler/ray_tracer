# frozen_string_literal: true

require_relative '../test_helper'

class TestVectorOperations < Minitest::Test
  include Math

  def test_adding_two_vectors
    vector1 = RayTracer::Vector.new(-2, 3, 1)
    vector2 = RayTracer::Vector.new(1, 1, 1)

    actual = vector1 + vector2

    assert_equal RayTracer::Vector.new(-1, 4, 2), actual
  end

  def test_adding_a_point_to_a_vector
    point = RayTracer::Point.new(3, -2, 5)
    vector = RayTracer::Vector.new(-2, 3, 1)

    actual = vector + point

    assert_equal RayTracer::Point.new(1, 1, 6), actual
  end

  def test_adding_other_object_to_vector
    vector = RayTracer::Vector.new(-2, 3, 1)

    assert_raises(TypeError) { vector + 1 }
  end

  def test_subtracting_two_vectors
    vector1 = RayTracer::Vector.new(3, 2, 1)
    vector2 = RayTracer::Vector.new(5, 6, 7)

    actual = vector1 - vector2

    assert_equal RayTracer::Vector.new(-2, -4, -6), actual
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

    actual = zero_vector - vector

    assert_equal RayTracer::Vector.new(-1, 2, -3), actual
  end

  def test_negating_a_vector
    vector = RayTracer::Vector.new(1, -2, 3, -4)

    assert_equal RayTracer::Vector.new(-1, 2, -3, 4), -vector
  end

  def test_multiplying_a_vector_by_a_scalar
    vector = RayTracer::Vector.new(1, -2, 3, -4)
    scalar = 3.5

    assert_equal RayTracer::Vector.new(3.5, -7, 10.5, -14), vector * scalar
  end

  def test_multiplying_a_scalar_by_a_vector
    vector = RayTracer::Vector.new(1, -2, 3, -4)
    scalar = 3.5

    assert_equal RayTracer::Vector.new(3.5, -7, 10.5, -14), scalar * vector
  end

  def test_dividing_a_vector_by_a_scalar
    vector = RayTracer::Vector.new(1, -2, 3, -4)
    scalar = 2

    assert_equal RayTracer::Vector.new(0.5, -1, 1.5, -2), vector / scalar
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
    assert_equal Math.sqrt(14), RayTracer::Vector.new(1, 2, 3).magnitude
  end

  def test_magnitude_of_a_vector5
    assert_equal Math.sqrt(14), RayTracer::Vector.new(-1, -2, -3).magnitude
  end

  def test_normalizing_a_vector1
    assert_equal RayTracer::Vector.new(1, 0, 0), RayTracer::Vector.new(4, 0, 0).normalize
  end

  def test_normalizing_a_vector2
    actual = RayTracer::Vector.new(1, 2, 3).normalize
    num = Math.sqrt(14)

    assert_equal RayTracer::Vector.new(1 / num, 2 / num, 3 / num), actual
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

    assert_equal RayTracer::Vector.new(-1, 2, -1), vector1.cross(vector2)
    assert_equal RayTracer::Vector.new(1, -2, 1),  vector2.cross(vector1)
  end

  def test_reflecting_a_vector_approaching_at_45_degrees
    vector = RayTracer::Vector.new(1, -1, 0)
    normal = RayTracer::Vector.new(0, 1, 0)

    assert_equal RayTracer::Vector.new(1, 1, 0), vector.reflect(normal:)
  end

  def test_reflecting_a_vector_off_a_slanted_surface
    vector = RayTracer::Vector.new(0, -1, 0)
    normal = RayTracer::Vector.new(sqrt(2) / 2, sqrt(2) / 2, 0)

    assert_equal RayTracer::Vector.new(1, 0, 0), vector.reflect(normal:)
  end
end
