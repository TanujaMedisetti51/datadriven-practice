def detect_outliers(values: list, k: float) -> list:
  value = 0
  li = []
  n = len(values)
  for each in values:
    value += each
  
  value = (value/n)*k
  
  for each in range(n):
    if values[each] > value:
      li.append(each)
  
  return li
  
  
  
  
    








  return
