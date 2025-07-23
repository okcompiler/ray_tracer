# frozen_string_literal: true

require_relative '../test_helper'

class TestSphere < Minitest::Test
  include Math

  def test_a_sphere_has_an_id
    sphere = RayTracer::Sphere.new

    assert_equal sphere.id, sphere.object_id
  end

  def test_a_sphere_has_a_center_at_the_origin
    sphere = RayTracer::Sphere.new

    assert_equal RayTracer::Point.origin, sphere.center
  end

  def test_spheres_are_unique
    sphere1 = RayTracer::Sphere.new
    sphere2 = RayTracer::Sphere.new

    refute_equal sphere1.id, sphere2.id
  end

  def test_a_sphere_has_a_default_material
    sphere = RayTracer::Sphere.new

    assert_equal RayTracer::Material.new, sphere.material
  end

  def test_a_sphere_may_be_assigned_a_material
    sphere = RayTracer::Sphere.new
    material = RayTracer::Material.new
    material.ambient = 1

    sphere.material = material

    assert_equal material, sphere.material
  end

  def test_a_sphere_has_a_default_transformation
    sphere = RayTracer::Sphere.new

    assert_equal RayTracer::Matrix.identity, sphere.transform
  end

  def test_changing_the_transformation_of_a_sphere
    sphere = RayTracer::Sphere.new
    transform = RayTracer::Matrix.translation(x: 2, y: 3, z: 4)

    sphere.transform = transform

    assert_equal transform, sphere.transform
  end

  def test_the_normal_on_a_sphere_at_a_point_on_the_x_axis
    sphere = RayTracer::Sphere.new
    world_point = RayTracer::Point.new(1, 0, 0)

    normal = sphere.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(1, 0, 0), normal
  end

  def test_the_normal_on_a_sphere_at_a_point_on_the_y_axis
    sphere = RayTracer::Sphere.new
    world_point = RayTracer::Point.new(0, 1, 0)

    normal = sphere.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(0, 1, 0), normal
  end

  def test_the_normal_on_a_sphere_at_a_point_on_the_z_axis
    sphere = RayTracer::Sphere.new
    world_point = RayTracer::Point.new(0, 0, 1)

    normal = sphere.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(0, 0, 1), normal
  end

  def test_the_normal_on_a_sphere_at_a_nonaxial_point
    sphere = RayTracer::Sphere.new
    world_point = RayTracer::Point.new(sqrt(3) / 3, sqrt(3) / 3, sqrt(3) / 3)

    normal = sphere.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(sqrt(3) / 3, sqrt(3) / 3, sqrt(3) / 3), normal
  end

  def test_the_normal_is_a_normalized_vector
    sphere = RayTracer::Sphere.new
    world_point = RayTracer::Point.new(sqrt(3) / 3, sqrt(3) / 3, sqrt(3) / 3)

    normal = sphere.normal_at(world_point:)

    assert_equal normal, normal.normalize
  end

  def test_computing_the_normal_on_a_translated_sphere
    sphere = RayTracer::Sphere.new
    sphere.transform = RayTracer::Matrix.translation(y: 1)
    world_point = RayTracer::Point.new(0, 1.70711, -0.70711)

    normal = sphere.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(0, 0.70711, -0.70711), normal
  end

  def test_computing_the_normal_on_a_transformed_sphere
    sphere = RayTracer::Sphere.new
    sphere.transform = RayTracer::Matrix.rotate_z(radians: PI / 5).scaling(y: 0.5)
    world_point = RayTracer::Point.new(0, sqrt(2) / 2, -sqrt(2) / 2)

    normal = sphere.normal_at(world_point:)

    assert_equal RayTracer::Vector.new(0, 0.97014, -0.24254), normal
  end
end
