FROM python:3.7-slim

WORKDIR /prj_for_deploy

COPY requirements.txt .
RUN pip3 install -r requirements.txt --no-cache-dir

COPY . .

# Применяем миграции и собираем статику (используем python3)
RUN python3 manage.py makemigrations
RUN python3 manage.py migrate
RUN python3 manage.py collectstatic --noinput

EXPOSE 8000

CMD ["gunicorn", "market_prj.wsgi:application", "--bind", "0.0.0.0:8000"]