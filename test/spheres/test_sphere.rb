# frozen_string_literal: true

require_relative '../test_helper'

class TestSphere < Minitest::Test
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
end
