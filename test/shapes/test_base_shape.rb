# frozen_string_literal: true

require 'test_helper'

class TestBaseShape < Minitest::Test
  include Math

  def setup
    @shape = DummyShape.new
  end

  class DummyShape < RayTracer::Shapes::BaseShape
    attr_reader :saved_ray

    def local_intersect_with(local_ray:)
      @saved_ray = local_ray
    end

    def local_normal_at(local_point:)
      RayTracer::Vector.new(local_point.x, local_point.y, local_point.z)
    end
  end

  def test_a_shape_has_a_default_transformation
    assert_equal RayTracer::Matrix.identity, @shape.transform
  end

  def test_assigning_a_transformation
    transform = RayTracer::Matrix.translation(x: 2, y: 3, z: 4)

    @shape.transform = transform

    assert_equal transform, @shape.transform
  end

  def test_the_default_material
    assert_equal RayTracer::Material.new, @shape.material
  end

  def test_assigning_a_material
    material = RayTracer::Material.new
    material.ambient = 1

    @shape.material = material

    assert_equal material, @shape.material
  end

  def test_intersecting_a_scaled_shape_with_a_ray
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    @shape.transform = RayTracer::Matrix.scaling(x: 2, y: 2, z: 2)

    @shape.intersect_with(ray:)

    assert_equal RayTracer::Point.new(0, 0, -2.5), @shape.saved_ray.origin
    assert_equal RayTracer::Vector.new(0, 0, 0.5), @shape.saved_ray.direction
  end

  def test_intersecting_a_translated_shape_with_a_ray
    origin = RayTracer::Point.new(0, 0, -5)
    direction = RayTracer::Vector.new(0, 0, 1)
    ray = RayTracer::Ray.new(origin:, direction:)
    @shape.transform = RayTracer::Matrix.translation(x: 5)

    @shape.intersect_with(ray:)

    assert_equal RayTracer::Point.new(-5, 0, -5), @shape.saved_ray.origin
    assert_equal RayTracer::Vector.new(0, 0, 1), @shape.saved_ray.direction
  end

  def test_computing_the_normal_on_a_translated_shape
    @shape.transform = RayTracer::Matrix.translation(y: 1)
    world_point = RayTracer::Point.new(0, 1.70711, -0.70711)

    normal = @shape.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(0, 0.70711, -0.70711), normal
  end

  def test_computing_the_normal_on_a_transformed_shape
    @shape.transform = RayTracer::Matrix.rotate_z(radians: PI / 5).scaling(y: 0.5)
    world_point = RayTracer::Point.new(0, sqrt(2) / 2, -sqrt(2) / 2)

    normal = @shape.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(0, 0.97014, -0.24254), normal
  end
end
