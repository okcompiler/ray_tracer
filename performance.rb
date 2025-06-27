# frozen_string_literal: true

require 'benchmark'

n = 5_000_000

class Tuple
  def initialize(x:, y:, z:)
    @x = x
    @y = y
    @z = z
    @w = 1.0
  end
end

TupleStruct = Struct.new('TupleStruct', :x, :y, :z, :w)
TupleData = Data.define(:x, :y, :z, :w)

# Warm-up
Tuple.new(x: 1.0, y: 2.0, z: 3.0)
TupleStruct.new(x: 1.0, y: 2.0, z: 3.0, w: 1.0)
TupleData.new(x: 1.0, y: 2.0, z: 3.0, w: 1.0)

def measure(label, &block)
  GC.start(full_mark: true, immediate_sweep: true)
  before = GC.stat
  timing = Benchmark.measure { block.call }
  after = GC.stat

  gc_count = after[:count] - before[:count]
  heap_delta = after[:heap_live_slots] - before[:heap_live_slots]

  puts "#{label.capitalize}:\n"
  puts "GC Count: #{gc_count}"
  puts "Time: #{timing}"
  puts "HeapΔ: #{heap_delta}"
  puts "\n"
end

measure('array') do
  n.times { [1.0, 2.0, 3.0, 1.0] }
end

measure('hash') do
  n.times { { x: 1.0, y: 2.0, z: 3.0, w: 1.0 } }
end

measure('tuple') do
  n.times { Tuple.new(x: 1.0, y: 2.0, z: 3.0) }
end

measure('struct') do
  n.times { TupleStruct.new(x: 1.0, y: 2.0, z: 3.0, w: 1.0) }
end

measure('data') do
  n.times { TupleData.new(x: 1.0, y: 2.0, z: 3.0, w: 1.0) }
end
