def string_to_number_mapping(s: str) -> dict:
  d = {}
  for index, char in enumerate(s):
    if char not in d:
      d[char] = index
  return d
  
  # d = {}
  # val = 0
  # for i in s:

  #   if i in d:
  #     val += 1
  #   else:
  #     d[i] = val
  #     val += 1
  # return d



      
      
      






  
