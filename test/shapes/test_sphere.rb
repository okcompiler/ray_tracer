# frozen_string_literal: true

require 'test_helper'

class TestSphere < Minitest::Test
  include Math

  def test_a_sphere_is_a_shape
    assert_kind_of RayTracer::Shapes::BaseShape, RayTracer::Sphere.new
  end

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

  def test_the_normal_on_a_sphere_at_a_point_on_the_x_axis
    sphere = RayTracer::Sphere.new
    local_point = RayTracer::Point.new(1, 0, 0)

    normal = sphere.local_normal_at(local_point:)

    assert_equal RayTracer::Vector.new(1, 0, 0), normal
  end

  def test_the_normal_on_a_sphere_at_a_point_on_the_y_axis
    sphere = RayTracer::Sphere.new
    local_point = RayTracer::Point.new(0, 1, 0)

    normal = sphere.local_normal_at(local_point:)

    assert_equal RayTracer::Vector.new(0, 1, 0), normal
  end

  def test_the_normal_on_a_sphere_at_a_point_on_the_z_axis
    sphere = RayTracer::Sphere.new
    local_point = RayTracer::Point.new(0, 0, 1)

    normal = sphere.local_normal_at(local_point:)

    assert_equal RayTracer::Vector.new(0, 0, 1), normal
  end

  def test_the_normal_on_a_sphere_at_a_nonaxial_point
    sphere = RayTracer::Sphere.new
    local_point = RayTracer::Point.new(sqrt(3) / 3, sqrt(3) / 3, sqrt(3) / 3)

    normal = sphere.local_normal_at(local_point:)

    assert_equal RayTracer::Vector.new(sqrt(3) / 3, sqrt(3) / 3, sqrt(3) / 3), normal
  end

  def test_the_normal_is_a_normalized_vector
    sphere = RayTracer::Sphere.new
    local_point = RayTracer::Point.new(sqrt(3) / 3, sqrt(3) / 3, sqrt(3) / 3)

    normal = sphere.local_normal_at(local_point:)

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

  def test_a_helper_for_producing_a_sphere_with_a_glassy_material
    glass_sphere = RayTracer::Sphere.glass

    assert_equal RayTracer::Matrix.identity, glass_sphere.transform
    assert_in_delta 1.0, glass_sphere.material.transparency
    assert_in_delta 1.5, glass_sphere.material.refractive_index
  end
end
