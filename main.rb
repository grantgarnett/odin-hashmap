require_relative "lib/hashmap"
require_relative "lib/hashset"

test = HashMap.new

test.set("apple", "red")
test.set("banana", "yellow")
test.set("carrot", "orange")
test.set("dog", "brown")
test.set("elephant", "gray")
test.set("frog", "green")
test.set("grape", "purple")
test.set("hat", "black")
test.set("ice cream", "white")
test.set("jacket", "blue")
test.set("kite", "pink")
test.set("lion", "golden")

puts test.capacity
puts test.length
test.set("lion", "yellow")
test.set("frog", "yellow")
test.set("dog", "black")
puts test.capacity
puts test.length
test.set("moon", "silver")
puts test.capacity
puts test.length
print test.entries
puts

puts "should be yellow: #{test.get('frog')}"
puts "should be true: #{test.has?('hat')}"
puts "should be false: #{test.has?('idk')}"
test.remove("hat")
puts "should be false: #{test.has?('hat')}"
puts "should be 12: #{test.length}"
print "should be keys: #{test.keys} \n"
print "should be values: #{test.values} \n"
print "should be entries: #{test.entries} \n"
test.clear
puts "should be empty array: #{test.entries}"

puts "\n\n"
puts "now testing Hashset"

test2 = HashSet.new

test2.set("apple")
test2.set("banana")
test2.set("carrot")
test2.set("dog")
test2.set("elephant")
test2.set("frog")
test2.set("grape")
test2.set("hat")
test2.set("ice cream")
test2.set("jacket")
test2.set("kite")
test2.set("lion")

puts test2.capacity
puts test2.length
test2.set("lion")
test2.set("frog")
test2.set("dog")
puts test2.capacity
puts test2.length
test2.set("moon")
puts test2.capacity
puts test2.length
puts

puts "should be true: #{test2.has?('hat')}"
puts "should be false: #{test2.has?('idk')}"
test2.remove("hat")
puts "should be false: #{test2.has?('hat')}"
puts "should be 12: #{test2.length}"
print "should be keys: #{test2.keys} \n"
test2.clear
puts "should be empty array: #{test2.keys}"
