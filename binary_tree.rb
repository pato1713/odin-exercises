module BinaryTree
  class Node
    attr_accessor :data, :left, :right

    def initialize(data)
      @data = data
      @left = nil
      @right = nil
    end
  end  

  class Tree  
    attr_accessor :root

    def initialize(data)
      @root = Node.new(data)
    end


    def append(data)
      create_new_node(root, data)
    end

    private

    def create_new_node(node, new_data)      
      if node.data > new_data
        if node.left == nil
          node.left = Node.new(new_data)
          return
        end
      
        create_new_node(node.left, new_data)
        return
      end

      if node.right == nil
        node.right = Node.new(new_data)
        return
      end

      create_new_node(node.right, new_data)
    end
  end
end

module BreadthFirst
  class LevelOrderTraversal
    def initialize(root)
      @root = root
      @queue = [@root.left, @root.right] # init the queue with the root children
    end

    def traverse
      result = [@root.data]

      until @queue.empty?
        data = check_node
        result.push(data) unless data.nil?
      end

      result
    end

    private

    def check_node
      node = @queue.shift
      if node == nil
        return
      end

      @queue.push(node.left)
      @queue.push(node.right)

      node.data 
    end
  end
end

module DepthFirst
  class DepthFirstTraversal
    def initialize(root)
      @root = root
    end 

    def traverse
      check_node(@root)
    end

    def check_node(node, result = [])
      if node == nil
        return
      end

      execute(node, result)

      result 
    end
  end

  class PreorderTraversal < DepthFirstTraversal
    def execute(node, result = [])
      result.push(node.data)
      check_node(node.left, result)
      check_node(node.right, result)
    end
  end

  class InorderTraversal < DepthFirstTraversal
    def execute(node, result = [])
      check_node(node.left, result)
      result.push(node.data)
      check_node(node.right, result)
    end
  end

  class PostorderTraversal < DepthFirstTraversal
    def execute(node, result = [])
      check_node(node.left, result)
      check_node(node.right, result)
      result.push(node.data)
    end
  end
end


# Test the traversals
tree = BinaryTree::Tree.new(50)
10.times { |_| tree.append(rand(1..100)) }
puts "--- Breadth First ---"
puts "Level Order Traversal: #{BreadthFirst::LevelOrderTraversal.new(tree.root).traverse}"
puts
puts "---  Depth First  ---"
puts "Preorder Traversal: #{DepthFirst::PreorderTraversal.new(tree.root).traverse}"
puts "Inorder Traversal: #{DepthFirst::InorderTraversal.new(tree.root).traverse}"
puts "Postorder Traversal: #{DepthFirst::PostorderTraversal.new(tree.root).traverse}"
