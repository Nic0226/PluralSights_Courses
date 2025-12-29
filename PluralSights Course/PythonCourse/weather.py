import requests

city = 'Malaysia'
url = 'http://api.weatherapi.com/v1/current.json?key=f7cb582e96814b15a7b162535252612&q='+city+'&aqi=no'
response = requests.get(url)
weather_json = response.json()

temp = weather_json.get('current').get('temp_f')
description = weather_json.get('current').get('condition').get('text')


print("Today's weather in", city, "is", description, 'and', temp, 'degree')