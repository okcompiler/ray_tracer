# frozen_string_literal: true

require 'forwardable'
require_relative 'float_utils'

module RayTracer
  class Matrix
    include FloatUtils
    extend Forwardable

    class << self
      def build(size: 4)
        raise InvalidSizeError, 'Valid matrix sizes are 2x2, 3x3, or 4x4' unless [2, 3, 4].include?(size)

        args = [0] * size**2
        new(*args)
      end

      def identity
        new(
          1, 0, 0, 0,
          0, 1, 0, 0,
          0, 0, 1, 0,
          0, 0, 0, 1
        )
      end
    end

    attr_reader :data

    def_delegators :@data, :size

    InvalidSizeError    = Class.new(StandardError)
    InvalidAccessError  = Class.new(StandardError)
    MultiplicationError = Class.new(StandardError)

    def initialize(*args)
      unless perfect_square?(args.count)
        raise InvalidSizeError,
              "#{args.count} arguments given but Matrix requires an equal number of rows and columns"
      end

      @data = build_data(args)
    end

    def [](row, column)
      return unless data[row]

      data[row][column]
    end

    def []=(row, column, value)
      raise InvalidAccessError, "Row #{row} is not a valid matrix row" unless data[row]
      raise InvalidAccessError, "Column #{column} is not a valid matrix column" unless data[row][column]

      data[row][column] = value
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

    def *(other)
      unless size == 4 && other.size == 4
        raise MultiplicationError, '4x4 matrices can only be multiplied by other 4x4 matrices or tuples'
      end

      if other.respond_to?(:tuple)
        multiply_tuple(other)
      else
        multiply_matrix(other)
      end
    end

    def transpose
      # NOTE: Creating a new instance of Matrix, but could also
      # mutate the original Matrix in-place

      transposed = self.class.build

      size.times do |row|
        size.times do |col|
          transposed[col, row] = self[row, col]
        end
      end

      transposed
    end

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

    def multiply_tuple(other)
      other = other.tuple
      product = []

      size.times do |row|
        product[row] = (self[row, 0] * other[0]) +
                       (self[row, 1] * other[1]) +
                       (self[row, 2] * other[2]) +
                       (self[row, 3] * other[3])
      end

      product
    end

    def multiply_matrix(other)
      product = self.class.build

      size.times do |row|
        size.times do |col|
          product[row, col] = (self[row, 0] * other[0, col]) +
                              (self[row, 1] * other[1, col]) +
                              (self[row, 2] * other[2, col]) +
                              (self[row, 3] * other[3, col])
        end
      end

      product
    end
  end
end
