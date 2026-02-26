require_relative "linked_list"
require "pry-byebug"

# a future description will exist here
class HashMap
  attr_reader :hash_array, :capacity

  def initialize
    @load_factor = 0.75
    @capacity = 16
    @hash_array = []
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = (prime_number * hash_code) + char.ord }

    hash_code
  end

  def set(key, value, bucket_number = hash(key) % @capacity)
    if length == (@load_factor * @capacity) &&
       !@hash_array[bucket_number].key?(key)
      @capacity *= 2
      reset_buckets
    end

    update_bucket(key, value, bucket_number)
  end

  def update_bucket(key, value, bucket_number)
    if hash_array[bucket_number].nil?
      @hash_array[bucket_number] = LinkedList.new
    end

    if @hash_array[bucket_number].key?(key)
      key_index = @hash_array[bucket_number].key_index(key)
      @hash_array[bucket_number].object_at(key_index).update_value(value)
    else
      @hash_array[bucket_number].append(key, value)
    end
  end

  def reset_buckets
    keys.each do |key|
      hashed_key = hash(key)
      new_bucket = hashed_key % @capacity
      prev_bucket = hashed_key % (@capacity / 2)

      next if new_bucket == prev_bucket

      key_index = @hash_array[prev_bucket].key_index(key)
      value = @hash_array[prev_bucket].at(key_index)
      @hash_array[prev_bucket].remove_at(key_index)

      update_bucket(key, value, new_bucket)
    end
  end

  def get(key)
    bucket_number = hash(key) % @capacity

    @hash_array[bucket_number].value_with_key(key)
  end

  def has?(key)
    keys.include?(key)
  end

  def remove(key)
    bucket_number = hash(key) % @capacity

    return unless @hash_array[bucket_number]&.key?(key)

    key_index = @hash_array[bucket_number].key_index(key)
    @hash_array[bucket_number].remove_at(key_index)
  end

  def length
    count = 0

    @hash_array.compact.each do |linked_list|
      count += linked_list.size
    end

    count
  end

  def clear
    keys.each { |key| remove(key) }
  end

  def keys
    key_arr = []

    key_arr << @hash_array.compact.map(&:return_keys)

    key_arr.flatten
  end

  def values
    value_arr = []

    value_arr << @hash_array.compact.map(&:return_values)

    value_arr.flatten
  end

  def entries
    value_arr = values
    key_arr = keys
    num_of_entries = key_arr.size
    key_val_arr = []

    num_of_entries.times do |i|
      key_val_arr[i] = [key_arr[i], value_arr[i]]
    end

    key_val_arr
  end
end
