def caesar_cipher
  puts "What words do you want to cipher?\n"
  words = gets.to_s.downcase.chomp
  puts "Do you want to shift to left or right?\n"
  shift = gets.to_s.downcase.chomp
  puts "How many steps do you want?\n"
  key = gets.to_i

  letters = "abcdefghijklmnopqrstuvwxyz".chars 

  encrypted = String(words).to_s.chars.map do |char|
    if letters.include?(char)
      index = letters.index(char)
      if shift == "left"
        letters[(index - Integer(key)) % letters.length]
      elsif shift == "right"
        letters[(index + Integer(key)) % letters.length]
      else 
        "Enter valid shift\n"
      end
    else 
      char
    end
  end.join

  puts encrypted
end

caesar_cipher


