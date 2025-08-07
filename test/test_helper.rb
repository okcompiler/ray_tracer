# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'ray_tracer'

require 'minitest/autorun'
require 'minitest/rg'
require 'pry'
require 'pry-byebug'

require_relative 'test_helpers/default_world_helper'

DELTA = RayTracer::FloatUtils::DELTA
