import requests # Sirve para enviar peticiones HTTP (GET, POST, PUT o DELETE).
from lxml import html # motor - módulo

url = "https://elpais.com"

response = requests.get(url, timeout=10) # Envía petición y evita que el servidor se quede colgado.
response.raise_for_status() #Si la web da error el programa se detiene.

tree = html.fromstring(response.content) # Toma el texto bruto y lo convierte en un objeto (tree)

# 1 - TÍTULO WEB
    # xpath busca elementos usando rutas
    # "/" ruta absoluta (busca desde la raíz del doc).
    # "//" ruta relativa (busca el elemento en cualquier parte del doc).
title = tree.xpath("//title/text()") #Busca la etiq "title" en cualquier parte del doc y extrae solo texto (no etiqts)
print("WEB TITLE:")
print(title[0] if title else "No title found")  #xpath siempre devuelve una lista. Como solo hay un titulo pedimos el primer elemento "[0]".

# 2 - LINKS HREF
print("\nLINKS:")
links = tree.xpath("//a/@href") # "a" busca todos los enlaces (<a> etiq.) y @href extrae el valor del atributo (la url a la que apunta el enlace)

for i, href in enumerate(links, start=1): # Recorre la lista de enlaces y les asigna un número contador (empezando en 1).
    print(f"{i}:{href}")