# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'ray_tracer'

require 'minitest/autorun'
require 'minitest/rg'

DELTA = RayTracer::FloatUtils::DELTA
