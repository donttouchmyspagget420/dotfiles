import requests

city_name = "Astana"

api_key = '5c820c8ac114850fd437e4e7c1e5d50c'
url = f'https://api.openweathermap.org/data/2.5/weather?q={city_name}&appid={api_key}'
response = requests.get(url)
data = response.json()
if data['cod'] == 200:
        temperature_k = data["main"]["feels_like"]
        temperature_c = temperature_k - 273.15
        weather_id = data["weather"][0]["id"]
else:
        temperature_c = 0
        weather_id = 0
match weather_id:
            case _ if 200 <= weather_id <= 232:

                emoji = "⛈"

            case _ if 300 <= weather_id <= 321:

                emoji = "🌦"

            case _ if 500 <= weather_id <= 531:

                emoji = "🌧"

            case _ if 600 <= weather_id <= 622:

                emoji = "❄"

            case _ if 701 <= weather_id <= 741:

                emoji ="🌫"

            case 762:

                emoji ="🌋"

            case 771:

                emoji ="💨"

            case 781:

                emoji = "🌪"

            case 800:

                emoji = "☀️"

            case _ if 801 <= weather_id <= 804:

                emoji = "☁"

            case _:

                emoji = ""

print(f'{emoji} {temperature_c:.0f}')
