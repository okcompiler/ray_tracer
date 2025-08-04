# frozen_string_literal: true

require_relative 'ray_tracer/camera'
require_relative 'ray_tracer/canvas'
require_relative 'ray_tracer/float_utils'
require_relative 'ray_tracer/light'
require_relative 'ray_tracer/material'
require_relative 'ray_tracer/matrix'
require_relative 'ray_tracer/ray'
require_relative 'ray_tracer/version'
require_relative 'ray_tracer/world'
require_relative 'ray_tracer/intersections/intersection'
require_relative 'ray_tracer/intersections/intersections'
require_relative 'ray_tracer/patterns/base_pattern'
require_relative 'ray_tracer/patterns/checkers'
require_relative 'ray_tracer/patterns/gradient'
require_relative 'ray_tracer/patterns/rings'
require_relative 'ray_tracer/patterns/stripes'
require_relative 'ray_tracer/shapes/base_shape'
require_relative 'ray_tracer/shapes/plane'
require_relative 'ray_tracer/shapes/sphere'
require_relative 'ray_tracer/tuples/point'
require_relative 'ray_tracer/tuples/vector'
require_relative 'ray_tracer/tuples/color'

module RayTracer
  Point  = Tuples::Point
  Vector = Tuples::Vector
  Color  = Tuples::Color

  Sphere = Shapes::Sphere
  Plane  = Shapes::Plane
end
