# frozen_string_literal: true

require_relative '../test_helper'

class TestPointOperations < Minitest::Test
  def test_adding_a_vector_to_a_point
    point = RayTracer::Point.new(3, -2, 5)
    vector = RayTracer::Vector.new(-2, 3, 1)

    result = point + vector

    assert_equal result, RayTracer::Point.new(1, 1, 6)
  end

  def test_adding_two_points
    point1 = RayTracer::Point.new(3, -2, 5)
    point2 = RayTracer::Point.new(3, -2, 5)

    assert_raises(TypeError) { point1 + point2 }
  end

  def test_adding_other_object_to_point
    point = RayTracer::Point.new(3, -2, 5)

    assert_raises(TypeError) { point + 1 }
  end

  def test_subtracting_two_points
    point1 = RayTracer::Point.new(3, 2, 1)
    point2 = RayTracer::Point.new(5, 6, 7)

    result = point1 - point2

    assert_equal result, RayTracer::Vector.new(-2, -4, -6)
  end

  def test_subtracting_a_vector_from_a_point
    point = RayTracer::Point.new(3, 2, 1)
    vector = RayTracer::Vector.new(5, 6, 7)

    result = point - vector

    assert_equal result, RayTracer::Point.new(-2, -4, -6)
  end

  def test_subtracting_other_object_from_point
    point = RayTracer::Point.new(3, 2, 1)

    assert_raises(TypeError) { point - 1 }
  end

  def test_negating_a_point
    point = RayTracer::Point.new(1, -2, 3, -4)

    assert_equal(-point, RayTracer::Point.new(-1, 2, -3, 4))
  end

  def test_multiplying_a_point_by_a_fraction
    point = RayTracer::Point.new(1, -2, 3, -4)
    scalar = 0.5

    assert_equal point * scalar, RayTracer::Point.new(0.5, -1, 1.5, -2)
  end

  def test_multiplying_a_scalar_by_a_point
    point = RayTracer::Point.new(1, -2, 3, -4)
    scalar = 3.5

    assert_equal scalar * point, RayTracer::Point.new(3.5, -7, 10.5, -14)
  end

  def test_dividing_a_point_by_a_scalar
    point = RayTracer::Point.new(1, -2, 3, -4)
    scalar = 2

    assert_equal point / scalar, RayTracer::Point.new(0.5, -1, 1.5, -2)
  end
end
