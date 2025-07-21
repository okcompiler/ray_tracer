# frozen_string_literal: true

require_relative 'ray_tracer/tuples/point'
require_relative 'ray_tracer/tuples/vector'
require_relative 'ray_tracer/tuples/color'
require_relative 'ray_tracer/canvas'
require_relative 'ray_tracer/float_utils'
require_relative 'ray_tracer/matrix'
require_relative 'ray_tracer/ray'

module RayTracer
  Point  = Tuples::Point
  Vector = Tuples::Vector
  Color  = Tuples::Color
end
