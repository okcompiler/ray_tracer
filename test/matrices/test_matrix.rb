# frozen_string_literal: true

require_relative '../test_helper'

class TestMatrix < Minitest::Test
  def setup
    @matrix = RayTracer::Matrix.new(
      1, 2, 3, 4,
      5.5, 6.5, 7.5, 8.5,
      9, 10, 11, 12,
      13.5, 14.5, 15.5, 16.5
    )
  end

  def test_creating_a_4x4_matrix
    [
      { expected: 1.0,  actual: @matrix[0, 0] },
      { expected: 4.0,  actual: @matrix[0, 3] },
      { expected: 5.5,  actual: @matrix[1, 0] },
      { expected: 7.5,  actual: @matrix[1, 2] },
      { expected: 11.0, actual: @matrix[2, 2] },
      { expected: 13.5, actual: @matrix[3, 0] },
      { expected: 15.5, actual: @matrix[3, 2] }
    ].each do |test|
      assert_in_delta test[:expected], test[:actual], DELTA
    end
  end

  def test_creating_a_default_2x2_matrix
    expected = [
      [0.0, 0.0],
      [0.0, 0.0]
    ]

    assert_equal expected, RayTracer::Matrix.build(size: 2).data
  end

  def test_creating_a_default_3x3_matrix
    expected = [
      [0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0]
    ]

    assert_equal expected, RayTracer::Matrix.build(size: 3).data
  end

  def test_creating_a_default_4x4_matrix
    expected = [
      [0.0, 0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0, 0.0],
      [0.0, 0.0, 0.0, 0.0]
    ]

    assert_equal expected, RayTracer::Matrix.build.data
  end

  def test_creating_an_invalid_default_matrix
    error = assert_raises(ArgumentError) { RayTracer::Matrix.build(size: 5) }
    assert_equal 'Valid matrix sizes are 2x2, 3x3, or 4x4', error.message
  end

  def test_creating_an_identity_matrix
    expected = [
      [1.0, 0.0, 0.0, 0.0],
      [0.0, 1.0, 0.0, 0.0],
      [0.0, 0.0, 1.0, 0.0],
      [0.0, 0.0, 0.0, 1.0]
    ]

    assert_equal expected, RayTracer::Matrix.identity.data
  end

  def test_a_matrix_has_data
    assert_instance_of Array, @matrix.data
  end

  def test_a_4x4_matrix_has_4_rows
    assert_equal 4, @matrix.data.length
  end

  def test_a_4x4_matrix_has_4_columns
    assert_instance_of Array, @matrix.data.first
    assert_equal 4, @matrix.data.first.length
  end

  def test_a_matrix_has_a_size
    assert_equal 4, @matrix.size
  end

  def test_cannot_create_a_matrix_without_arguments
    error = assert_raises(ArgumentError) { RayTracer::Matrix.new }
    assert_equal 'Invalid number of arguments', error.message
  end

  def test_cannot_create_a_non_square_matrix
    error = assert_raises(ArgumentError) do
      RayTracer::Matrix.new(
        1, 2, 3, 4,
        5.5, 6.5, 7.5, 8.5,
        9, 10, 11, 12
      )
    end

    assert_equal '12 arguments given but Matrix requires an equal number of rows and columns', error.message
  end

  def test_cannot_access_out_of_bounds_element
    [
      @matrix[1, 4],
      @matrix[4, 2]
    ].each { |test| assert_nil test }
  end

  def test_a_4x4_matrix_has_a_visual_representation
    expected = <<~OUTPUT
      | 1.0  | 2.0  | 3.0  | 4.0  |
      | 5.5  | 6.5  | 7.5  | 8.5  |
      | 9.0  | 10.0 | 11.0 | 12.0 |
      | 13.5 | 14.5 | 15.5 | 16.5 |
    OUTPUT

    assert_output(expected) { puts @matrix }
  end

  def test_creating_a_2x2_matrix
    @matrix = RayTracer::Matrix.new(
      -3, 5,
      1, -2
    )

    [
      { expected: -3.0, actual: @matrix[0, 0] },
      { expected: 5.0,  actual: @matrix[0, 1] },
      { expected: 1.0,  actual: @matrix[1, 0] },
      { expected: -2.0, actual: @matrix[1, 1] }
    ].each do |test|
      assert_in_delta test[:expected], test[:actual], DELTA
    end
  end

  def test_a_2x2_matrix_has_a_visual_representation
    @matrix = RayTracer::Matrix.new(
      -3, 5,
      1, -2
    )

    expected = <<~OUTPUT
      | -3.0 | 5.0  |
      | 1.0  | -2.0 |
    OUTPUT

    assert_output(expected) { puts @matrix }
  end

  def test_creating_a_3x3_matrix
    @matrix = RayTracer::Matrix.new(
      -3, 5, 0,
      1, -2, -7,
      0, 1, 1
    )

    [
      { expected: -3.0, actual: @matrix[0, 0] },
      { expected: -2.0, actual: @matrix[1, 1] },
      { expected: 1.0,  actual: @matrix[2, 2] }
    ].each do |test|
      assert_in_delta test[:expected], test[:actual], DELTA
    end
  end

  def test_a_3x3_matrix_has_a_visual_representation
    @matrix = RayTracer::Matrix.new(
      -3, 5, 0,
      1, -2, -7,
      0, 1, 1
    )

    expected = <<~OUTPUT
      | -3.0 | 5.0  | 0.0  |
      | 1.0  | -2.0 | -7.0 |
      | 0.0  | 1.0  | 1.0  |
    OUTPUT

    assert_output(expected) { puts @matrix }
  end

  def test_comparing_identical_matrices
    assert_equal @matrix, @matrix.dup
  end

  def test_comparing_identical_2x2_matrices
    matrix1 = RayTracer::Matrix.new(
      1, 2,
      3, 4
    )

    matrix2 = RayTracer::Matrix.new(
      1, 2,
      3, 4
    )

    assert_equal matrix1, matrix2
  end

  def test_comparing_different_2x2_matrices
    matrix1 = RayTracer::Matrix.new(
      1, 2,
      3, 4
    )

    matrix2 = RayTracer::Matrix.new(
      0, 2,
      3, 4
    )

    refute_equal matrix1, matrix2
  end

  def test_comparing_matrices_with_different_sizes
    matrix1 = RayTracer::Matrix.new(
      1, 2,
      3, 4
    )

    matrix2 = RayTracer::Matrix.new(
      1, 2, 3,
      4, 5, 6,
      7, 8, 9
    )

    refute_equal matrix1, matrix2
  end

  def test_comparing_a_matrix_with_other_object
    refute_equal [1, 2, 3], @matrix
    refute_equal 'matrix', @matrix
  end

  def test_matrix_element_assignment
    assert_equal 999, @matrix[0, 0] = 999
  end

  def test_invalid_matrix_row_during_assignment
    error = assert_raises(RayTracer::Matrix::InvalidAccessError) { @matrix[10, 0] = 1 }
    assert_equal 'Row 10 is not a valid matrix row', error.message
  end

  def test_invalid_matrix_column_during_assignment
    error = assert_raises(RayTracer::Matrix::InvalidAccessError) { @matrix[0, 10] = 1 }
    assert_equal 'Column 10 is not a valid matrix column', error.message
  end
end
