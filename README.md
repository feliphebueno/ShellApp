# Basic Python/Django App

Hey there! Here’s a quick guide on how to set up and run this app:

### Setup

1. Download and install [Docker](https://www.docker.com/get-started/)
2. Build the Docker image:
  ```bash
  docker-compose build
  ```
3. Start the container:
  ```bash
  docker-compose up -d
  ```
4. Run this command to set up Django with the database migrations and create a root user for the Django admin:
  ```bash
  docker exec -it shell_app_django-app_1 ./bin/container_setup.sh
  ```
5. Now you can access the app at http://localhost:8000/
6. To access the admin panel, go to http://localhost:8000/admin/ and use these credentials:
    * User: root
    * Pass: admin


### Usage
If you want to run any command inside the container:
```
docker exec -it shell_app_django-app_1 <linux-command-here>
```

# Services in this project
| Service        | Port  | Name         |
|----------------|-------|-------------|
| Django App     | 8000  | django-app  |
| Postgres Server| 5432  | postgres-app|

If you want to connect external applications to access the DB (like HeidiSQL, for example), you can use this info:
```
host: localhost
port: 5432
user: postgres
pass: postgres
DB: app_db
```
