def the_never_ending_sequence(n: int):
  if n <= 0:
    return []
  else:
    
    list1= [0]
    n1 = 0
    n2 = 1
    for i in range(1,n):
      
      n1 = n2
      n2 = list1[-1]
      list1.append(n1 + n2)

  
  return list1
    
  
  
