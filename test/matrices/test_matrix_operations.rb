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

  # NOTE: The following two tests might change in the future.
  # It might be possible to use the wrapper directly, i.e. Point,
  # Vector, or Color, but I might have instead have to call #tuple first.
  # Also, right now the output is an instance of the wrapper, but it might
  # change to a tuple (Array).
  # It might also be useful to implement #coerce.
  def test_multiplying_a_matrix_by_a_point
    matrix = RayTracer::Matrix.new(
      1, 2, 3, 4,
      2, 4, 4, 2,
      8, 6, 4, 1,
      0, 0, 0, 1
    )

    point = RayTracer::Point.new(1, 2, 3)

    assert_equal RayTracer::Point.new(18, 24, 33), matrix * point
  end

  def test_multiplying_a_matrix_by_a_vector
    matrix = RayTracer::Matrix.new(
      1, 2, 3, 4,
      2, 4, 4, 2,
      8, 6, 4, 1,
      0, 0, 0, 1
    )

    vector = RayTracer::Vector.new(1, 2, 3)

    assert_equal RayTracer::Vector.new(14, 22, 32), matrix * vector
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

    assert_equal RayTracer::Point.new(1.0, 2.0, 3.0, 4.0), RayTracer::Matrix.identity * tuple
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

  def test_calculating_the_determinant_of_a_2x2_matrix
    matrix = RayTracer::Matrix.new(
      1, 5,
      -3, 2
    )

    assert_equal 17, matrix.determinant
  end

  def test_a_submatrix_of_a_3x3_matrix_is_a_2x2_matrix
    matrix = RayTracer::Matrix.new(
      1, 5, 0,
      -3, 2, 7,
      0, 6, -3
    )

    expected = RayTracer::Matrix.new(
      -3, 2,
      0, 6
    )

    assert_equal expected, matrix.submatrix(row: 0, col: 2)
  end

  def test_a_submatrix_of_a_4x4_matrix_is_a_3x3_matrix
    matrix = RayTracer::Matrix.new(
      -6, 1, 1, 6,
      -8, 5, 8, 6,
      -1, 0, 8, 2,
      -7, 1, -1, 1
    )

    expected = RayTracer::Matrix.new(
      -6, 1, 6,
      -8, 8, 6,
      -7, -1, 1
    )

    assert_equal expected, matrix.submatrix(row: 2, col: 1)
  end

  def test_calculating_a_minor_of_a_3x3_matrix
    matrix = RayTracer::Matrix.new(
      3, 5, 0,
      2, -1, -7,
      6, -1, 5
    )

    submatrix = matrix.submatrix(row: 1, col: 0)

    assert_in_delta 25.0, submatrix.determinant, DELTA
    assert_in_delta 25.0, matrix.minor(row: 1, col: 0), DELTA
  end

  def test_calculating_a_cofactor_of_a_3x3_matrix
    matrix = RayTracer::Matrix.new(
      3, 5, 0,
      2, -1, -7,
      6, -1, 5
    )

    assert_in_delta(-12.0, matrix.minor(row: 0, col: 0),    DELTA)
    assert_in_delta(-12.0, matrix.cofactor(row: 0, col: 0), DELTA)
    assert_in_delta(25.0,  matrix.minor(row: 1, col: 0),    DELTA)
    assert_in_delta(-25.0, matrix.cofactor(row: 1, col: 0), DELTA)
  end

  def test_calculating_the_determinant_of_a_3x3_matrix
    matrix = RayTracer::Matrix.new(
      1, 2, 6,
      -5, 8, -4,
      2, 6, 4
    )

    assert_in_delta(56.0,   matrix.cofactor(row: 0, col: 0), DELTA)
    assert_in_delta(12.0,   matrix.cofactor(row: 0, col: 1), DELTA)
    assert_in_delta(-46.0,  matrix.cofactor(row: 0, col: 2), DELTA)
    assert_in_delta(-196.0, matrix.determinant,              DELTA)
  end

  def test_calculating_the_determinant_of_a_4x4_matrix
    matrix = RayTracer::Matrix.new(
      -2, -8, 3, 5,
      -3, 1, 7, 3,
      1, 2, -9, 6,
      -6, 7, 7, -9
    )

    assert_in_delta(690.0,   matrix.cofactor(row: 0, col: 0), DELTA)
    assert_in_delta(447.0,   matrix.cofactor(row: 0, col: 1), DELTA)
    assert_in_delta(210.0,   matrix.cofactor(row: 0, col: 2), DELTA)
    assert_in_delta(51.0,    matrix.cofactor(row: 0, col: 3), DELTA)
    assert_in_delta(-4071.0, matrix.determinant,              DELTA)
  end

  def test_that_a_matrix_is_invertible
    matrix = RayTracer::Matrix.new(
      6, 4, 4, 4,
      5, 5, 7, 6,
      4, -9, 3, -7,
      9, 1, 7, -6
    )

    assert_in_delta(-2120.0, matrix.determinant, DELTA)
    assert_predicate(matrix, :invertible?)
  end

  def test_that_a_matrix_is_non_invertible
    matrix = RayTracer::Matrix.new(
      -4, 2, -2, -3,
      9, 6, 2, 6,
      0, -5, 1, -5,
      0, 0, 0, 0
    )

    assert_in_delta(0.0, matrix.determinant, DELTA)
    refute_predicate(matrix, :invertible?)
  end

  def test_calculating_the_inverse_of_a_matrix1
    matrix = RayTracer::Matrix.new(
      -5, 2, 6, -8,
      1, -5, 1, 8,
      7, 7, -6, -7,
      1, -3, 7, 4
    )

    inverse = matrix.inverse

    assert_in_delta(532.0, matrix.determinant, DELTA)
    assert_in_delta(-160.0, matrix.cofactor(row: 2, col: 3), DELTA)
    assert_in_delta(-160.0 / 532.0, inverse[3, 2], DELTA)
    assert_in_delta(105.0, matrix.cofactor(row: 3, col: 2), DELTA)
    assert_in_delta(105.0 / 532.0, inverse[2, 3], DELTA)

    assert_equal RayTracer::Matrix.new(
      0.21805, 0.45113, 0.24060, -0.04511,
      -0.80827, -1.45677, -0.44361, 0.52068,
      -0.07895, -0.22368, -0.05263, 0.19737,
      -0.52256, -0.81391, -0.30075, 0.30639
    ), inverse
  end

  def test_calculating_the_inverse_of_a_matrix2
    matrix = RayTracer::Matrix.new(
      8, -5, 9, 2,
      7, 5, 6, 1,
      -6, 0, 9, 6,
      -3, 0, -9, -4
    )

    inverse = matrix.inverse

    assert_equal RayTracer::Matrix.new(
      -0.15385, -0.15385, -0.28205, -0.53846,
      -0.07692, 0.12308, 0.02564, 0.03077,
      0.35897, 0.35897, 0.43590, 0.92308,
      -0.69231, -0.69231, -0.76923, -1.92308
    ), inverse
  end

  def test_calculating_the_inverse_of_a_matrix3
    matrix = RayTracer::Matrix.new(
      9, 3, 0, 9,
      -5, -2, -6, -3,
      -4, 9, 6, 4,
      -7, 6, 6, 2
    )

    inverse = matrix.inverse

    assert_equal RayTracer::Matrix.new(
      -0.04074, -0.07778, 0.14444, -0.22222,
      -0.07778, 0.03333, 0.36667, -0.33333,
      -0.02901, -0.14630, -0.10926, 0.12963,
      0.17778, 0.06667, -0.26667, 0.33333
    ), inverse
  end

  def test_multiplying_a_product_by_its_inverse
    matrix1 = RayTracer::Matrix.new(
      3, -9, 7, 3,
      3, -8, 2, -9,
      -4, 4, 4, 1,
      -6, 5, -1, 1
    )

    matrix2 = RayTracer::Matrix.new(
      8, 2, 2, 2,
      3, -1, 7, 0,
      7, 0, 5, 4,
      6, -2, 0, 5
    )

    product = matrix1 * matrix2

    assert_equal matrix1, product * matrix2.inverse
  end

  def test_a_non_invertible_matrix_cannot_be_inverted
    matrix = RayTracer::Matrix.build

    matrix.stub(:determinant, 0.0) do
      assert_raises(RayTracer::Matrix::NotInvertibleError) { matrix.inverse }
    end
  end

  def test_a_matrix_multiplied_by_its_inverse_equals_the_identity_matrix
    matrix = RayTracer::Matrix.new(
      1, 2, 3, 3,
      4, 5, 6, 7,
      7, 8, 10, 10,
      1, 2, 3, -3
    )

    inverse = matrix.inverse

    assert_equal RayTracer::Matrix.identity, matrix * inverse
  end

  def test_inverse_of_the_transpose_equals_transpose_of_the_inverse
    matrix = RayTracer::Matrix.new(
      1, 2, 3, 3,
      4, 5, 6, 7,
      7, 8, 10, 10,
      1, 2, 3, -3
    )

    assert_equal matrix.transpose.inverse, matrix.inverse.transpose
  end
end
