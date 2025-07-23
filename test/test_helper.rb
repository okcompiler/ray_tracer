# frozen_string_literal: true

require 'minitest/autorun'
require 'minitest/rg'
require_relative '../lib/ray_tracer'

include Math

DELTA = RayTracer::FloatUtils::DELTA
