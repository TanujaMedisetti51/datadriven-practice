# def reverse_words(sentence):
  
#   list = sentence.split()
#   result = ""
#   for each in range(len(list)-1,-1,-1):
#     result += list[each] + " "
    
    
    
  
#   return result.strip()



def reverse_words(sentence):
  words = sentence.split()
  result = []
  for each in range(len(words) - 1, -1, -1):
    result.append(words[each])
  return " ".join(result)
