# frozen_string_literal: true

require 'forwardable'
require_relative 'float_utils'

module RayTracer
  class Matrix
    include FloatUtils
    extend Forwardable

    attr_reader :data

    def_delegators :@data, :size

    InvalidMatrixSizeError = Class.new(StandardError)

    def initialize(*args)
      unless perfect_square?(args.count)
        raise InvalidMatrixSizeError,
              "#{args.count} arguments given but Matrix requires an equal number of rows and columns"
      end

      @data = build_data(args)
    end

    def [](row, column)
      return unless data[row]

      data[row][column]
    end

    def to_s
      # pad one space on each side
      total_space = longest_num_string.length + 2

      result = ''
      data.each do |row|
        row.each do |num|
          result += "|#{num.to_s.center(total_space)}"
        end

        result += "|\n"
      end

      result
    end

    def ==(other)
      return false unless other.is_a?(self.class)
      return false unless size == other.size

      data.flatten.zip(other.data.flatten).all? { within_delta?(it.first, it.last) }
    end
    alias eql? ==

    def hash = data.hash

    private

    def perfect_square?(count)
      root = Math.sqrt(count).to_i
      root * root == count
    end

    def build_data(args)
      result = []
      args.each_slice(Math.sqrt(args.count).to_i) { result << it.map(&:to_f) }
      result
    end

    def longest_num_string = data.flatten.map(&:to_s).max_by(&:length)
  end
end
