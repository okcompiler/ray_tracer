# frozen_string_literal: true

$LOAD_PATH.unshift File.expand_path('../lib', __dir__)
require 'ray_tracer'

require 'minitest/autorun'
require 'minitest/rg'
require 'pry'
require 'pry-byebug'

Dir[File.expand_path('support/**/*.rb', __dir__)].each { |f| require f }

DELTA = RayTracer::FloatUtils::DELTA
