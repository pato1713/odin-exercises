class Node
  attr_accessor :data, :prev, :next

  def initialize(data)
    @data = data
    @prev = nil
    @next = nil
  end
end

class LinkedList
  attr_accessor :head, :tail

  def initialize
    @head = nil
    @tail = nil
  end

  def append(value)
    new_node = Node.new(value)

    if head.nil? 
      self.head = new_node
      return
    end

    if tail.nil?
      self.head.next = new_node
      self.tail = new_node
    end

    tail.next = new_node
    new_node.prev = tail
    self.tail = new_node
  end

  def prepend(value)
    new_node = Node.new(value)

    if head.nil?
      self.head = new_node
      return
    end

    self.head.prev = new_node
    new_node.next = head
    self.head = new_node
  end

  def size
    count = 0
    curr_node = head

    while curr_node != nil
      count += 1
      curr_node = curr_node.next
    end

    count
  end
  
  def at(index)
    count = 0
    curr_node = head

    until curr_node.nil? || count == index
      count += 1
      curr_node = curr_node.next
    end

    curr_node
  end

  def pop
    self.tail = self.tail.prev
  end

  def contains?(value)
    curr_node = head
    
    until curr_node.nil? || value == curr_node.data
      curr_node = curr_node.next
    end
    
    curr_node.nil?
  end
  
  def find(value)
    count = 0
    curr_node = head
    
    until curr_node.nil? || value == curr_node.data
      count += 1
      curr_node = curr_node.next
    end
    
    curr_node.nil? ? -1 : count
  end

  def to_s
    curr_node = head
    result = ""

    until curr_node.nil? 
      if curr_node != head
        result += " -> "
      end
      result += "( #{curr_node.data} )"
      curr_node = curr_node.next
    end

    result += " -> nil "

    result
  end
end

list = LinkedList.new

list.append('dog')
list.append('cat')
list.append('parrot')
list.append('hamster')
list.append('snake')
list.append('turtle')

puts list
