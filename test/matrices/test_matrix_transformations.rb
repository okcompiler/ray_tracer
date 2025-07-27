# frozen_string_literal: true

require 'test_helper'

class TestMatrixTransformations < Minitest::Test
  include Math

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

  def test_rotating_a_point_around_the_x_axis
    point = RayTracer::Point.new(0, 1, 0)
    half_quarter = RayTracer::Matrix.rotation_x(radians: PI / 4)
    full_quarter = RayTracer::Matrix.rotation_x(radians: PI / 2)

    assert_equal RayTracer::Point.new(0, sqrt(2) / 2, sqrt(2) / 2), half_quarter * point
    assert_equal RayTracer::Point.new(0, 0, 1), full_quarter * point
  end

  def test_the_inverse_of_an_x_rotation_rotates_in_the_opposite_direction
    point = RayTracer::Point.new(0, 1, 0)
    half_quarter = RayTracer::Matrix.rotation_x(radians: PI / 4)
    inverse = half_quarter.inverse

    assert_equal RayTracer::Point.new(0, sqrt(2) / 2, -sqrt(2) / 2), inverse * point
  end

  def test_rotating_a_point_around_the_y_axis
    point = RayTracer::Point.new(0, 0, 1)
    half_quarter = RayTracer::Matrix.rotation_y(radians: PI / 4)
    full_quarter = RayTracer::Matrix.rotation_y(radians: PI / 2)

    assert_equal RayTracer::Point.new(sqrt(2) / 2, 0, sqrt(2) / 2), half_quarter * point
    assert_equal RayTracer::Point.new(1, 0, 0), full_quarter * point
  end

  def test_rotating_a_point_around_the_z_axis
    point = RayTracer::Point.new(0, 1, 0)
    half_quarter = RayTracer::Matrix.rotation_z(radians: PI / 4)
    full_quarter = RayTracer::Matrix.rotation_z(radians: PI / 2)

    assert_equal RayTracer::Point.new(-sqrt(2) / 2, sqrt(2) / 2, 0), half_quarter * point
    assert_equal RayTracer::Point.new(-1, 0, 0), full_quarter * point
  end

  def test_a_shearing_transformation_moves_x_in_proportion_to_y
    transform = RayTracer::Matrix.shearing(xy: 1)
    point = RayTracer::Point.new(2, 3, 4)

    assert_equal RayTracer::Point.new(5, 3, 4), transform * point
  end

  def test_a_shearing_transformation_moves_x_in_proportion_to_z
    transform = RayTracer::Matrix.shearing(xz: 1)
    point = RayTracer::Point.new(2, 3, 4)

    assert_equal RayTracer::Point.new(6, 3, 4), transform * point
  end

  def test_a_shearing_transformation_moves_y_in_proportion_to_x
    transform = RayTracer::Matrix.shearing(yx: 1)
    point = RayTracer::Point.new(2, 3, 4)

    assert_equal RayTracer::Point.new(2, 5, 4), transform * point
  end

  def test_a_shearing_transformation_moves_y_in_proportion_to_z
    transform = RayTracer::Matrix.shearing(yz: 1)
    point = RayTracer::Point.new(2, 3, 4)

    assert_equal RayTracer::Point.new(2, 7, 4), transform * point
  end

  def test_a_shearing_transformation_moves_z_in_proportion_to_x
    transform = RayTracer::Matrix.shearing(zx: 1)
    point = RayTracer::Point.new(2, 3, 4)

    assert_equal RayTracer::Point.new(2, 3, 6), transform * point
  end

  def test_a_shearing_transformation_moves_z_in_proportion_to_y
    transform = RayTracer::Matrix.shearing(zy: 1)
    point = RayTracer::Point.new(2, 3, 4)

    assert_equal RayTracer::Point.new(2, 3, 7), transform * point
  end

  def test_individual_transformations_are_applied_in_sequence
    point1 = RayTracer::Point.new(1, 0, 1)
    rotation = RayTracer::Matrix.rotation_x(radians: PI / 2)
    scaling = RayTracer::Matrix.scaling(x: 5, y: 5, z: 5)
    translation = RayTracer::Matrix.translation(x: 10, y: 5, z: 7)

    # NOTE: Apply rotation first.
    point2 = rotation * point1

    assert_equal RayTracer::Point.new(1, -1, 0), point2

    # NOTE: Apply scaling next.
    point3 = scaling * point2

    assert_equal RayTracer::Point.new(5, -5, 0), point3

    # NOTE: Apply translation last.
    point4 = translation * point3

    assert_equal RayTracer::Point.new(15, 0, 7), point4
  end

  def test_chained_transformations_must_be_applied_in_reverse_order
    point = RayTracer::Point.new(1, 0, 1)
    rotation = RayTracer::Matrix.rotation_x(radians: PI / 2)
    scaling = RayTracer::Matrix.scaling(x: 5, y: 5, z: 5)
    translation = RayTracer::Matrix.translation(x: 10, y: 5, z: 7)

    transform = translation * scaling * rotation

    assert_equal RayTracer::Point.new(15, 0, 7), transform * point
  end

  def test_chained_transformations_can_be_written_using_a_fluent_api
    point = RayTracer::Point.new(1, 0, 1)

    transform = RayTracer::Matrix
                .rotate_x(radians: PI / 2)
                .scale(x: 5, y: 5, z: 5)
                .translate(x: 10, y: 5, z: 7)

    assert_equal RayTracer::Point.new(15, 0, 7), transform * point
  end

  def test_the_transformation_matrix_for_the_default_orientation
    from = RayTracer::Point.new(0, 0, 0)
    to = RayTracer::Point.new(0, 0, -1)
    up = RayTracer::Vector.new(0, 1, 0)

    transform = RayTracer::Matrix.view_transform(from:, to:, up:)

    assert_equal RayTracer::Matrix.identity, transform
  end

  def test_a_view_transformation_matrix_looking_in_the_positive_z_direction
    from = RayTracer::Point.new(0, 0, 0)
    to = RayTracer::Point.new(0, 0, 1)
    up = RayTracer::Vector.new(0, 1, 0)

    transform = RayTracer::Matrix.view_transform(from:, to:, up:)

    assert_equal RayTracer::Matrix.scaling(x: -1, z: -1), transform
  end

  def test_the_view_transformation_moves_the_world
    from = RayTracer::Point.new(0, 0, 8)
    to = RayTracer::Point.new(0, 0, 0)
    up = RayTracer::Vector.new(0, 1, 0)

    transform = RayTracer::Matrix.view_transform(from:, to:, up:)

    assert_equal RayTracer::Matrix.translation(z: -8), transform
  end

  def test_an_arbitrary_view_transformation
    from = RayTracer::Point.new(1, 3, 2)
    to = RayTracer::Point.new(4, -2, 8)
    up = RayTracer::Vector.new(1, 1, 0)

    transform = RayTracer::Matrix.view_transform(from:, to:, up:)

    assert_equal RayTracer::Matrix.new(
      -0.50709, 0.50709, 0.67612, -2.36643,
      0.76772, 0.60609, 0.12122, -2.82843,
      -0.35857, 0.59761, -0.71714, 0.00000,
      0.00000, 0.00000, 0.00000, 1.00000
    ), transform
  end
end
