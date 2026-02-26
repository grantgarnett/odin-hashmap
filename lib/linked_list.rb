require_relative "node"

# a future description belongs here
class LinkedList
  def initialize
    @head = nil
    @tail = nil
  end

  def append(key, value = nil)
    new_node = Node.new(key, value)

    if @head.nil?
      @head = @tail = new_node
    else
      @tail.update_pointer(new_node)
      @tail = new_node
    end
  end

  def size
    return 0 if @head.nil?

    current_node = @head
    count = 1

    until current_node.next.nil?
      count += 1
      current_node = current_node.next
    end

    count
  end

  def value_with_key(key)
    current_node = @head

    until current_node.nil?
      return current_node.value if current_node.key == key

      current_node = current_node.next
    end

    nil
  end

  def key_index(key)
    current_node = @head
    index_at = 0

    until current_node.nil?
      return index_at if current_node.key == key

      index_at += 1
      current_node = current_node.next
    end

    nil
  end

  def at(index)
    current_node = @head
    index_at = 0

    until current_node.nil?
      return current_node.value if index_at == index

      index_at += 1
      current_node = current_node.next
    end

    nil
  end

  def object_at(index)
    current_node = @head
    index_at = 0

    until current_node.nil?
      return current_node if index_at == index

      index_at += 1
      current_node = current_node.next
    end

    nil
  end

  def remove_at(index)
    raise IndexError if index.negative? || index > size

    if index.zero?
      pop
      return
    end

    before = object_at(index - 1)
    after = object_at(index + 1)
    before&.update_pointer(after)
  end

  def pop
    return nil if @head.nil?

    removed_obj = @head
    @head = @head.next
    removed_obj
  end

  def return_keys
    keys_arr = []
    current_node = @head

    until current_node.nil?
      keys_arr << current_node.key
      current_node = current_node.next
    end

    keys_arr
  end

  def return_values
    values_arr = []
    current_node = @head

    until current_node.nil?
      values_arr << current_node.value
      current_node = current_node.next
    end

    values_arr
  end

  def key?(key)
    current_node = @head

    until current_node.nil?
      return true if current_node.key == key

      current_node = current_node.next
    end

    false
  end
end
