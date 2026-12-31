


def closest_mapping(keys: list[int], values: list[int]) -> dict[str, int]:
  dict1 = {}
  for key in keys:
    for value in values:
      if key in dict1:
        if abs(key - dict1[key]) > abs(key - value):
          dict1[key]  = value
        if abs(key - dict1[key]) == abs(key - value):
           dict1[key] = min(dict1[key],value)
      else:
          dict1[key]  = value
  return dict1
          
        
