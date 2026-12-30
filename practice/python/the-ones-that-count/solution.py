def activity_time_ledger(activities: list[dict], targets: list[str]) -> int:
  summation = 0
  for activity in activities:
    if activity['name'] in targets:
      summation += activity['minutes']
      
  return summation
      
