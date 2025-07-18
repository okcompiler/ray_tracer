# frozen_string_literal: true

require_relative '../test_helper'

class TestMatrixTransformations < Minitest::Test
  def test_multiplying_by_a_translation_matrix
    transform = RayTracer::Matrix.translation(x: 5, y: -3, z: 2)
    point = RayTracer::Point.new(-3, 4, 5)

    assert_equal RayTracer::Point.new(2, 1, 7), transform * point
  end

  def test_multiplying_by_the_inverse_of_a_translation_matrix
    transform = RayTracer::Matrix.translation(x: 5, y: -3, z: 2)
    inverse = transform.inverse
    point = RayTracer::Point.new(-3, 4, 5)

    assert_equal RayTracer::Point.new(-8, 7, 3), inverse * point
  end

  def test_translation_does_not_affect_vectors
    transform = RayTracer::Matrix.translation(x: 5, y: -3, z: 2)
    vector = RayTracer::Vector.new(-3, 4, 5)

    assert_equal vector, transform * vector
  end

  def test_a_scaling_matrix_applied_to_a_point
    transform = RayTracer::Matrix.scaling(x: 2, y: 3, z: 4)
    point = RayTracer::Point.new(-4, 6, 8)

    assert_equal RayTracer::Point.new(-8, 18, 32), transform * point
  end

  def test_a_scaling_matrix_applied_to_a_vector
    transform = RayTracer::Matrix.scaling(x: 2, y: 3, z: 4)
    vector = RayTracer::Vector.new(-4, 6, 8)

    assert_equal RayTracer::Vector.new(-8, 18, 32), transform * vector
  end

  def test_multiplying_by_the_inverse_of_a_scaling_matrix
    transform = RayTracer::Matrix.scaling(x: 2, y: 3, z: 4)
    inverse = transform.inverse
    vector = RayTracer::Vector.new(-4, 6, 8)

    assert_equal RayTracer::Vector.new(-2, 2, 2), inverse * vector
  end

  def test_reflection_is_scaling_by_a_negative_value
    transform = RayTracer::Matrix.scaling(x: -1, y: 1, z: 1)
    point = RayTracer::Point.new(2, 3, 4)

    assert_equal RayTracer::Point.new(-2, 3, 4), transform * point
  end
end
