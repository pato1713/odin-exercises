module HashMap
  class Node
    attr_accessor :key, :value, :next

    def initialize(key, value)
      @key = key
      @value = value      
    end
  end

  # this is a single linked list actually
  class Bucket
    def initialize(key, value)
      @head = Node.new(key, value)
    end

    def empty?
      @head.nil?
    end

    def append(key, value)
      new_node = Node.new(key, value)    
      n = @head

      until n.next.nil?
        n = n.next
      end
      
      n.next = new_node
    end

    def find(key)
      n = @head

      until n.nil? || n.key == key
        n = n.next
      end

      n
    end
    
    def remove(key)
      n = @head

      if n.key == key
        @head = n.next
        return n
      end

      until n.next.nil? || n.next.key == key
        n = n.next
      end

      return nil if n.next.nil?
      
      next_n = n.next
      n.next = n.next.next
      
      next_n
    end

    def size
      count = 0
      n = @head

      until n.nil?
        count += 1
        n = n.next
      end

      return count
    end

    def each
      n = @head

      until n.nil?
        yield n
        n = n.next
      end
    end
  end

  class Map
    LOAD_FACTOR = 0.75
    PRIME = 31
    INITIAL_CAPACITY = 16

    attr_reader :capacity

    def initialize
      @capacity = INITIAL_CAPACITY    
      @buckets = Array.new(INITIAL_CAPACITY)
    end

    def set(key, value)
      remove(key) if has?(key)

      h = hash(key)
      raise IndexError if invalid_hash?(h)
    
      if @buckets[h].nil?
        @buckets[h] = Bucket.new(key, value)
      else
        @buckets[h].append(key, value)
      end

      if capacity_limit_reached?
        increase_capacity
        rehash_items
      end
    end

    def get(key)
      h = hash(key)
      raise IndexError if invalid_hash?(h)
      b = @buckets[h]
      return nil if b.nil?

      node = b.find(key)
      node.nil? ? nil : node.value
    end

    def has?(key)
      h = hash(key)
      raise IndexError if invalid_hash?(h)
      b = @buckets[h]
      return false if b.nil?

      node = b.find(key)

      node.nil? ? false : true
    end

    def remove(key)
      h = hash(key)
      raise IndexError if invalid_hash?(h)
      b = @buckets[h]
      return nil if b.nil?

      value = b.remove(key)
      @buckets[h] = nil if b.empty?

      value
    end

    def length
      @buckets.reduce(0) { |result, bucket|  result += bucket.nil? ? 0 : bucket.size }
    end

    def clear
      @buckets = Array.new(capacity)
    end

    def keys
      map_node { |n| n.key }
    end

    def values
      map_node { |n| n.value }
    end

    def entries 
      map_node { |n| [n.key, n.value] }
    end

    private 
    def hash(key)
      hash_code = 0
      
      key.each_char { |char| hash_code = PRIME * hash_code + char.ord }

      hash_code % capacity
    end

    def invalid_hash?(hash)
      hash.negative? || hash >= @buckets.length
    end

    def capacity_limit_reached?
      length > capacity * LOAD_FACTOR
    end

    def increase_capacity
      @capacity = capacity * 2
    end

    def each_node
      @buckets.each do |bucket|
        next if bucket.nil?
        bucket.each { |n| yield n }
      end
    end

    def map_node
      nodes = []
      @buckets.each do |bucket|
        next if bucket.nil?
        bucket.each { |n| nodes.push(yield n) }
      end
      nodes
    end

    def rehash_items
      old_values = @buckets
      
      clear

      old_values.each do |bucket|
        next if bucket.nil?

        bucket.each { |n| set(n.key, n.value) }
      end
    end
  end
end


# test
test = HashMap::Map.new
test.set('apple', 'red')
test.set('banana', 'yellow')
test.set('carrot', 'orange')
test.set('dog', 'brown')
test.set('elephant', 'gray')
test.set('frog', 'green')
test.set('grape', 'purple')
test.set('hat', 'black')
test.set('ice cream', 'white')
test.set('jacket', 'blue')
test.set('kite', 'pink')
test.set('lion', 'golden')

p test.capacity

test.set('lion', 'sd')

p test.capacity

test.set('dwarf', "cyan")

p test.capacity
p test.keys
p test.values
p test.entries
