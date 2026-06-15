FROM python:3.7-slim

WORKDIR /prj_for_deploy

COPY requirements.txt .
RUN pip3 install -r requirements.txt --no-cache-dir

COPY . .

# Применяем миграции и собираем статику
RUN python manage.py makemigrations
RUN python manage.py migrate
RUN python manage.py collectstatic --noinput

EXPOSE 8000

CMD ["gunicorn", "market_prj.wsgi:application", "--bind", "0.0.0.0:8000"]