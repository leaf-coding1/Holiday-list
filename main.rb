#!/usr/bin/env ruby

PackedItem = Struct.new(:name, :packed, :num)

def newItem(name)
    PackedItem.new(name, false, 1)
end

items = [
    newItem("belt"),
    newItem("shampoo"),
    newItem("soap"),
    newItem("lip cream"),
    newItem("tooth brush"),
    newItem("tooth paste"),
    newItem("conditioner"),
    newItem("hair brush"),
    newItem("deodorant"),
    newItem("phone charger"),
    newItem("shaver"),
    newItem("towel"),
    newItem("undie"),
    newItem("sock"),
    newItem("shirt"),
    newItem("pijama")
]

breakfast = [
    newItem("cereal"),
    newItem("milk")
]

items.concat(File.readlines("example_medicine.txt", chomp: true).map do |line| name = line
    newItem(name)
end
)

puts "How many nights are you there?"
days = Integer(gets.chomp)
puts "How many pants?"
pants = Integer(gets.chomp)
puts "How many shorts?"
shorts = Integer(gets.chomp)
puts "How many shoes do you need?"
shoes = Integer(gets.chomp)
puts "How many jackets are you taking?"
jackets = Integer(gets.chomp)
puts "How many swimmers are you taking?"
swimmers = Integer(gets.chomp)
puts "Do you need to bring breakfast? (Y/N)"
breakfast_response = gets.chomp 

if breakfast_response.casecmp?("y")
    for i in breakfast
        items << i 
    end
end

for i in items
    if i.name == "undie" || i.name == "sock" || i.name == "shirt"
        i.num = days
    end
end

if pants > 0
    items << PackedItem.new("pant", false, pants)
end
if shorts > 0
    items << PackedItem.new("short", false, shorts)
end
if shoes > 0
    items << PackedItem.new("shoe", false, shoes)
end
if jackets > 0
    items << PackedItem.new("jacket", false, jackets)
end

if swimmers > 0
    items << newItem("beach towel")
    items << newItem("sun cream")
end

 for i in items 
    if i.packed == false && i.num == 1 && (i.name == "shoe" || i.name == "pijama")
        puts "bring #{i.name}s"
    elsif i.packed == false && i.num == 1
        puts "bring #{i.name}"
    elsif i.packed == false
        puts "number of #{i.name}s is #{i.num}"
    end
end

userInput = gets.chomp

while userInput != "exit" && items.any? { |i| !i.packed}
    puts "\n"
    for i in items 
        if userInput == i.name 
            i.packed = true
        end
        if i.packed == false && i.num == 1 && (i.name == "shoe" || i.name == "pijama")
            puts "bring #{i.name}s"
        elsif i.packed == false && i.num == 1
            puts "bring #{i.name}"
        elsif i.packed == false
            puts "number of #{i.name}s is #{i.num}"
        end
    end

    userInput = gets.chomp
end

