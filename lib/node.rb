# This class creates a node object to be used in
# the context of a singly linked list.
class Node
  attr_reader :key, :value, :next

  def initialize(key = nil, value = nil, next_node = nil)
    @key = key
    @value = value
    @next = next_node
  end

  def update_pointer(new_node)
    @next = new_node
  end

  def update_value(new_value)
    @value = new_value
  end
end
