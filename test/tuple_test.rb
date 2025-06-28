# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/ray_tracer'

class TupleTest < Minitest::Test
  DELTA = Float::EPSILON

  def test_a_point_is_a_tuple
    a = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.x, 4.3, DELTA
    assert_in_delta a.y, -4.2, DELTA
    assert_in_delta a.z, 3.1, DELTA
    assert_in_delta a.w, 1.0, DELTA
    assert_instance_of Point, a
    refute_instance_of Vector, a
  end

  def test_a_vector_is_a_tuple
    a = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_in_delta a.x, 4.3, DELTA
    assert_in_delta a.y, -4.2, DELTA
    assert_in_delta a.z, 3.1, DELTA
    assert_in_delta a.w, 0.0, DELTA
    assert_instance_of Vector, a
    refute_instance_of Point, a
  end

  def test_two_duplicate_points_are_equal
    tuple1 = Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Point.new(x: 4.3, y: -4.2, z: 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_duplicate_vectors_are_equal
    tuple1 = Vector.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    assert_equal tuple1, tuple2
  end

  def test_two_different_points_are_not_equal
    tuple1 = Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Point.new(x: 0.0, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end

  def test_two_different_vectors_are_not_equal
    tuple1 = Vector.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Vector.new(x: 0.0, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end

  def test_a_point_and_a_vector_are_not_equal
    tuple1 = Point.new(x: 4.3, y: -4.2, z: 3.1)
    tuple2 = Vector.new(x: 4.3, y: -4.2, z: 3.1)

    refute_equal tuple1, tuple2
  end
end
