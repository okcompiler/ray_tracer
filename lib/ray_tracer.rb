# frozen_string_literal: true

# require_relative 'ray_tracer/tuples/tuple'
# require_relative 'ray_tracer/tuples/point'
# require_relative 'ray_tracer/tuples/vector'

require_relative 'ray_tracer/new_tuples/point'
require_relative 'ray_tracer/new_tuples/vector'
require_relative 'ray_tracer/new_tuples/color'

module RayTracer
  Point = NewTuples::Point
  Vector = NewTuples::Vector
  Color = NewTuples::Color
end
