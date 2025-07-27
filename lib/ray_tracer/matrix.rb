# frozen_string_literal: true

require 'forwardable'
require_relative 'float_utils'

module RayTracer
  class Matrix
    include FloatUtils
    include Math
    extend Math
    extend Forwardable

    InvalidAccessError  = Class.new(StandardError)
    MultiplicationError = Class.new(StandardError)
    NotInvertibleError  = Class.new(StandardError)

    class << self
      def build(size: 4)
        raise ArgumentError, 'Valid matrix sizes are 2x2, 3x3, or 4x4' unless [2, 3, 4].include?(size)

        args = [0] * (size**2)
        new(*args)
      end

      # NOTE: Only the 4x4 identity matrix is necessary for the ray tracer.
      def identity
        new(
          1, 0, 0, 0,
          0, 1, 0, 0,
          0, 0, 1, 0,
          0, 0, 0, 1
        )
      end

      def translation(x: 0, y: 0, z: 0)
        transform do |matrix|
          matrix[0, 3] = x.to_f
          matrix[1, 3] = y.to_f
          matrix[2, 3] = z.to_f
        end
      end
      alias translate translation

      def scaling(x: 1, y: 1, z: 1)
        transform do |matrix|
          matrix[0, 0] = x.to_f
          matrix[1, 1] = y.to_f
          matrix[2, 2] = z.to_f
        end
      end
      alias scale scaling

      def rotation_x(radians: 0)
        radians = radians.to_f

        transform do |matrix|
          matrix[1, 1] = cos(radians)
          matrix[1, 2] = -sin(radians)
          matrix[2, 1] = sin(radians)
          matrix[2, 2] = cos(radians)
        end
      end
      alias rotate_x rotation_x

      def rotation_y(radians: 0)
        radians = radians.to_f

        transform do |matrix|
          matrix[0, 0] = cos(radians)
          matrix[0, 2] = sin(radians)
          matrix[2, 0] = -sin(radians)
          matrix[2, 2] = cos(radians)
        end
      end
      alias rotate_y rotation_y

      def rotation_z(radians: 0)
        radians = radians.to_f

        transform do |matrix|
          matrix[0, 0] = cos(radians)
          matrix[0, 1] = -sin(radians)
          matrix[1, 0] = sin(radians)
          matrix[1, 1] = cos(radians)
        end
      end
      alias rotate_z rotation_z

      def shearing(xy: 0, xz: 0, yx: 0, yz: 0, zx: 0, zy: 0) # rubocop:disable Metrics/ParameterLists
        transform do |matrix|
          matrix[0, 1] = xy.to_f
          matrix[0, 2] = xz.to_f
          matrix[1, 0] = yx.to_f
          matrix[1, 2] = yz.to_f
          matrix[2, 0] = zx.to_f
          matrix[2, 1] = zy.to_f
        end
      end
      alias shear shearing

      def transform(&block)
        identity.tap { |identity| block.call(identity) }
      end

      def view_transform(from:, to:, up:)
        forward = (to - from).normalize
        left    = forward.cross(up.normalize)
        true_up = left.cross(forward)

        orientation = Matrix.new(
          left.x,     left.y,     left.z,     0,
          true_up.x,  true_up.y,  true_up.z,  0,
          -forward.x, -forward.y, -forward.z, 0,
          0,          0,          0,          1
        )

        orientation * translation(x: -from.x, y: -from.y, z: -from.z)
      end
    end

    attr_reader :data

    def_delegators :@data, :size

    def initialize(*args)
      raise ArgumentError, 'Invalid number of arguments' if args.empty?

      unless perfect_square?(args.count)
        raise ArgumentError,
              "#{args.count} arguments given but Matrix requires an equal number of rows and columns"
      end

      @data = build_data(args)
    end

    def [](row, col)
      return unless data[row]

      data[row][col]
    end

    # NOTE: Mutates the original Matrix
    def []=(row, col, value)
      assert_dimensions!(row:, col:)

      data[row][col] = value.to_f
    end

    # NOTE: Return a new Matrix to enforce immutability
    def with(row:, col:, value:)
      assert_dimensions!(row:, col:)

      data_copy = copy_data
      data_copy[row][col] = value.to_f
      self.class.new(*data_copy.flatten)
    end

    def to_s
      # NOTE: Pad one space on each side.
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

      data.flatten.zip(other.data.flatten).all? do |element_pair|
        within_delta?(element_pair.first, element_pair.last)
      end
    end
    alias eql? ==

    def hash = data.hash

    def *(other)
      # NOTE: Don't worry about multiplying 2x2 or 3x3 matrices.
      # It's not required for the ray tracer to function.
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
      # mutate the original Matrix in-place.

      transposed = self.class.build

      size.times do |row|
        size.times do |col|
          transposed[col, row] = self[row, col]
        end
      end

      transposed
    end

    def determinant
      return @determinant if defined? @determinant

      @determinant = 0

      if size == 2
        @determinant = (self[0, 0] * self[1, 1]) - (self[0, 1] * self[1, 0])
      else
        size.times do |col|
          @determinant += self[0, col] * cofactor(row: 0, col:)
        end
      end

      @determinant
    end

    def submatrix(row:, col:)
      assert_dimensions!(row:, col:)

      data_copy = copy_data
      data_copy.delete_at(row)
      data_copy.each { |row| row.delete_at(col) }

      self.class.new(*data_copy.flatten)
    end

    def minor(row:, col:)
      submatrix(row:, col:).determinant
    end

    def cofactor(row:, col:)
      minor(row:, col:).then do |minor|
        # NOTE: Don't return -0.0 for aesthetic reasons.
        if (row + col).even? || minor.zero?
          minor
        else
          -minor
        end
      end
    end

    def invertible?
      !determinant.zero?
    end

    def inverse
      raise NotInvertibleError unless invertible?

      inverted = self.class.build(size:)

      size.times do |row|
        size.times do |col|
          inverted[col, row] = cofactor(row:, col:) / determinant
        end
      end

      inverted
    end

    def translation(**)
      self.class.translation(**) * self
    end
    alias translate translation

    def scaling(**)
      self.class.scaling(**) * self
    end
    alias scale scaling

    def rotation_x(**)
      self.class.rotation_x(**) * self
    end
    alias rotate_x rotation_x

    def rotation_y(**)
      self.class.rotation_y(**) * self
    end
    alias rotate_y rotation_y

    def rotation_z(**)
      self.class.rotation_z(**) * self
    end
    alias rotate_z rotation_z

    def shearing(**)
      self.class.shearing(**) * self
    end
    alias shear shearing

    private

    def perfect_square?(count)
      root = sqrt(count).to_i
      root * root == count
    end

    def build_data(args)
      result = []
      args.each_slice(sqrt(args.count).to_i) { |row| result << row.map(&:to_f) }
      result
    end

    def longest_num_string = data.flatten.map(&:to_s).max_by(&:length)

    def multiply_tuple(other)
      product = []

      size.times do |row|
        product[row] = (self[row, 0] * other.tuple[0]) +
                       (self[row, 1] * other.tuple[1]) +
                       (self[row, 2] * other.tuple[2]) +
                       (self[row, 3] * other.tuple[3])
      end

      other.class.new(*product)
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

    def copy_data = data.dup.map(&:dup)

    def assert_dimensions!(row:, col:)
      raise InvalidAccessError, "Row #{row} is not a valid matrix row" unless data[row]
      raise InvalidAccessError, "Column #{col} is not a valid matrix column" unless data[row][col]
    end
  end
end
