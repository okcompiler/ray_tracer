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

    error = assert_raises(RayTracer::Matrix::MultiplicationError) { matrix * matrix }
    assert_equal '4x4 matrices can only be multiplied by other 4x4 matrices or tuples', error.message
  end

  def test_multiplying_a_matrix_by_a_tuple
    matrix = RayTracer::Matrix.new(
      1, 2, 3, 4,
      2, 4, 4, 2,
      8, 6, 4, 1,
      0, 0, 0, 1
    )

    # NOTE: This might change in the future.
    # It might be possible to use the tuple directly, i.e. Point,
    # Vector, or Color, but I might have to call #tuple directly.
    # Also, right now the output is a tuple (Array), but it might
    # change to a new Point, Vector, or Color.
    # It might also be useful to implement #coerce.
    tuple = RayTracer::Point.new(1, 2, 3)

    assert_equal [18.0, 24.0, 33.0, 1.0], matrix * tuple
  end

  def test_multiplying_a_matrix_by_the_identity_matrix
    matrix = RayTracer::Matrix.new(
      0, 1, 2, 4,
      1, 2, 4, 8,
      2, 4, 8, 16,
      4, 8, 16, 32
    )

    assert_equal matrix, matrix * RayTracer::Matrix.identity
  end

  def test_multiplying_the_identity_matrix_by_a_tuple
    tuple = RayTracer::Point.new(1, 2, 3, 4)

    assert_equal [1.0, 2.0, 3.0, 4.0], RayTracer::Matrix.identity * tuple
  end

  def test_transposing_a_matrix
    matrix = RayTracer::Matrix.new(
      0, 9, 3, 0,
      9, 8, 0, 8,
      1, 8, 5, 3,
      0, 0, 5, 8
    )

    expected = RayTracer::Matrix.new(
      0, 9, 1, 0,
      9, 8, 8, 0,
      3, 0, 5, 5,
      0, 8, 3, 8
    )

    assert_equal expected, matrix.transpose
  end

  def test_transposing_the_identity_matrix
    assert_equal RayTracer::Matrix.identity, RayTracer::Matrix.identity.transpose
  end
end
