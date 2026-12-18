def search_by_genre(cinema:list, genre: str) -> list:
   for i in cinema:
          if genre not in i["genre"]:
              return []
          elif genre in i["genre"]:
              return f"[{i}]"
          
   

cinema = [
    {"title": "Avatar", "genre": "Fantastika", "price": 40000},
    {"title": "Sherlock", "genre": "Detektiv", "price": 30000},
    {"title": "Oq yo'l", "genre": "Drama", "price": 25000},
    {"title": "Dune", "genre": "Fantastika", "price": 35000}
]

print(search_by_genre(cinema, "Fantastika"))
