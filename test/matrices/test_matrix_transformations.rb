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
end
