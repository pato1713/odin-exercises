module KnightsTravails
  class Position
    include Comparable
    attr_accessor :x, :y, :prev_position
    
    def initialize(x, y, prev_position = nil)
      @x = x
      @y = y
      @prev_position = prev_position
    end

    def valid?
      x.between?(0, 7) && y.between?(0, 7)
    end

    def valid_moves
      [ 
        Position.new(x + 2, y + 1, self),
        Position.new(x + 2, y - 1, self),
        Position.new(x - 2, y + 1, self),
        Position.new(x - 2, y - 1, self),
        Position.new(x + 1, y + 2, self),
        Position.new(x - 1, y + 2, self),
        Position.new(x + 1, y - 2, self),
        Position.new(x - 1, y - 2, self),
      ].filter(&:valid?)
    end

    def to_s
      [x, y].to_s
    end

    def <=>(other)
      [x, y] <=> [other.x, other.y]
    end

    def eql?(other)
      x == other.x && y == other.y
    end

    def hash
      [x, y].hash
    end
  end

  class KnightMoves
    def knight_moves(start, finish)
      queue = [start]
      visited_nodes = []
      result = []

      until queue.empty?
        position = queue.shift
        visited_nodes << position

        possible_next_moves = position.valid_moves - visited_nodes.to_a
        queue.concat(possible_next_moves)

        if position == finish
          result = backtrack(position)
          break 
        end
      end

      result
    end


    def backtrack(position)
      result = []

      until position.prev_position.nil?
        result << position
        position = position.prev_position
      end

      # last position insert
      result << position

      result.reverse
    end
  end
end 


# test
knight = KnightsTravails::KnightMoves.new
puts knight.knight_moves(KnightsTravails::Position.new(0, 0), KnightsTravails::Position.new(7, 7))