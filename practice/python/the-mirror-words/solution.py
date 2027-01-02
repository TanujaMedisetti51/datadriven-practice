def reverse_each_word(sentence):
  list1 = sentence.split(" ")
  stringg = ''
  
  for each in list1:
     stringg += each[::-1] + " "

  return stringg[:-1]
