

module BalancedBST
  class Node
    include Comparable

    attr_accessor :data, :left, :right

    def initialize(data)
      @data = data
    end

    def <=>(other)
      data <=> other.data
    end
  end

  class Tree
    def initialize(array)
      @root = build_tree(array.uniq.sort) 
    end

    def pretty_print(node = @root, prefix = '', is_left = true)
      pretty_print(node.right, "#{prefix}#{is_left ? '│   ' : '    '}", false) if node.right
      puts "#{prefix}#{is_left ? '└── ' : '┌── '}#{node.data}"
      pretty_print(node.left, "#{prefix}#{is_left ? '    ' : '│   '}", true) if node.left
    end

    def insert(value)
      insert_helper(@root, value)
    end

    def delete(value)
      delete_helper(@root, value)
    end

    def find(value)
      find_helper(@root, value)
    end

    def level_order(&block)
      return breadth_first_traversal_rec if block.nil?
      breadth_first_traversal_iter(&block)
    end

    def inorder(node = @root, result = [])
      return if node.nil?

      inorder(node.left, result)
      result << node.data
      inorder(node.right, result)

      result
    end

    def preorder(node = @root, result = [])
      return if node.nil?

      result << node.data
      preorder(node.left, result)
      preorder(node.right, result)

      result
    end

    def postorder(node = @root, result = [])
      return if node.nil?

      postorder(node.left, result)
      postorder(node.right, result)
      result << node.data

      result
    end

    def height(value)
      node = find(value)
      return node if node.nil?

      height_helper(node)
    end

    def depth(value, node = @root, count = 0)
      return node if node.nil?

      return count if node.data == value
              
      left_depth = depth(value, node.left, count + 1)
      return left_depth if !left_depth.nil?

      right_depth = depth(value, node.right, count + 1)
      return right_depth if !right_depth.nil?

      nil
    end

    def balanced?(node = @root)
      return true if node.left.nil? && node.right.nil?
      return height(node.right.data) == 0 if node.left.nil?
      return height(node.left.data) == 0 if node.right.nil?

      is_balanced = (height(node.left.data) - height(node.right.data)).abs <= 1
      balanced?(node.left) && balanced?(node.right) && is_balanced
    end

    def rebalance
      @root = build_tree(inorder)
    end

    private 
    def build_tree(array)
      build_tree_helper(0, array.length - 1, array)  
    end

    def build_tree_helper(start_idx, end_idx, array)
      mid_idx = (start_idx + end_idx) / 2
      value = array[mid_idx]

      return nil if start_idx > end_idx
        
      node = Node.new(value)

      node.left = build_tree_helper(start_idx, mid_idx - 1, array)
      node.right = build_tree_helper(mid_idx + 1, end_idx, array)

      node
    end

    # iterative breadth-first
    def breadth_first_traversal_iter
      result = []
      queue = [@root]
     
      until queue.empty?
        node = queue.shift        
        result << node.data
        yield node.data if block_given?
        queue << node.left if !node.left.nil?
        queue << node.right if !node.right.nil?
      end

      result
    end

    # recursive breadth-first
    def breadth_first_traversal_rec(node = @root, result = [], level = 0)
      return result.flatten if node.nil?
    
      result[level] = [] if result[level].nil?
      result[level].append(node.data)
      
      breadth_first_traversal_rec(node.left, result, level + 1)
      breadth_first_traversal_rec(node.right, result, level + 1)
    end

    def delete_helper(node, value)
      return node if node.nil?

      if node.data == value
        # 1 or 0 children case
        return node.right if node.left.nil?
        return node.left if node.right.nil?

        # 2 children case
        successor = inorder_successor(node)
        node.data = successor.data
        node.right = delete_helper(node.right, successor.data)
        return node
      end

      # traverse tree
      if node.data > value
        node.left = delete_helper(node.left, value)
        return node
      end

      node.right = delete_helper(node.right, value)
      node
    end

    def inorder_successor(node)
      n = node.right

      until n.nil? || n.left.nil?
        n = n.left
      end

      n
    end

    def find_helper(node, value)
      return node if node.nil? || node.data == value
      return find_helper(node.left, value) if node.data > value

      find_helper(node.right, value)
    end

    def insert_helper(node, value)
      return Node.new(value) if node.nil?
        
      if node.data > value
        node.left = insert_helper(node.left, value)
      else 
        node.right = insert_helper(node.right, value)
      end

      node
    end

    def height_helper(node, count = 0)
      return count - 1 if node.nil?

      left_height = height_helper(node.left, count + 1)
      right_height = height_helper(node.right, count + 1)
      
      [left_height, right_height].max
    end
  end
end



# test
tree = BalancedBST::Tree.new((Array.new(15) { rand(1..100) }))
tree.pretty_print
puts "BST balanced: #{tree.balanced?}"
p tree.level_order
p tree.inorder
p tree.postorder
p tree.preorder

# make tree imbalanced
tree.insert(213)
tree.insert(214)
tree.insert(413)
tree.insert(423)
tree.insert(713)
tree.insert(513)
tree.insert(313)
tree.pretty_print
puts "BST balanced: #{tree.balanced?}"

tree.rebalance
p tree.level_order
p tree.inorder
p tree.postorder
p tree.preorder
tree.pretty_print
puts "BST balanced: #{tree.balanced?}"