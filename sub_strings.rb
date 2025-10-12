dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit", "sit"]

def sub_strings(str_words, dictionary = [])
  result = Hash.new(0)
  words = String(str_words).downcase.scan(/\w+/)

  words.each do |word|
    dictionary.each do |entry|
      if word.include?(entry)
        result[entry] += 1
      end
    end
  end
  puts result
end


sub_strings("How are you doing partner? Im sitting around", dictionary)