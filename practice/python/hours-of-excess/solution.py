def detect_outliers(values: list, k: float) -> list:
  if not values:
    return []
    
  threshold = (sum(values) / len(values)) * k
  return [i for i, val in enumerate(values) if val > threshold]
#   value = 0
#   li = []
#   n = len(values)
#   for each in values:
#     value += each
  
#   value = (value/n)*k
  
#   for each in range(n):
#     if values[] > value:
#       li.append(each)
  
#   return li




  
  
  
  
    








  return
