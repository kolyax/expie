# 1. Базове зображення: визначає основу, на якій будуватиметься образ.
# Використовуємо офіційний тонкий образ Python 
FROM python:3.12

# 2. Робочий каталог: встановлює робочий каталог всередині контейнера
WORKDIR /app

# 3. Копіювання залежностей: копіюємо requirements.txt на хост
COPY requirements.txt .

# 4. Встановлення залежностей: встановлює бібліотеки Python з файлу requirements.txt
RUN pip install --no-cache-dir -r requirements.txt


# 5. Копіювання коду: копіює решту коду програми 
COPY . .
EXPOSE 8080

CMD ["python", "main.py"]
