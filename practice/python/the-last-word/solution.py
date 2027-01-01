def reverse_words(sentence):
  
  list = sentence.split()
  result = ""
  for each in range(len(list)-1,-1,-1):
    result += list[each] + " "
    
    
    
  
  return result.strip()
