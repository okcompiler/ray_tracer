# frozen_string_literal: true

require_relative '../test_helper'

class TestMatrixOperations < Minitest::Test
  def test_multiplying_two_4x4_matrices
    matrix1 = RayTracer::Matrix.new(
      1, 2, 3, 4,
      5, 6, 7, 8,
      9, 8, 7, 6,
      5, 4, 3, 2
    )

    matrix2 = RayTracer::Matrix.new(
      -2, 1, 2, 3,
      3, 2, 1, -1,
      4, 3, 6, 5,
      1, 2, 7, 8
    )

    expected = RayTracer::Matrix.new(
      20, 22, 50, 48,
      44, 54, 114, 108,
      40, 58, 110, 102,
      16, 26, 46, 42
    )

    assert_equal expected, matrix1 * matrix2
  end

  def test_can_only_multiply_4x4_matrices_together
    matrix = RayTracer::Matrix.new(
      1, 2,
      3, 4
    )

    error = assert_raises(RayTracer::Matrix::InvalidSizeError) { matrix * matrix }
    assert_equal 'Only 4x4 matrices can be multiplied', error.message
  end
end
