def stock_span(prices: list) -> list:
  price_list = []
  for i in range(len(prices)-1,-1,-1):
    count = 0
    
    for each in range(i,-1,-1):
      if prices[i] >= prices[each]:
        count += 1
      else:
        break
      
        
    price_list.append(count)
  return price_list[::-1]
