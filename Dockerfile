FROM mysql:latest
ENV MYSQL_DATABASE=medical_db
COPY 1_setup_database.sql /docker-entrypoint-initdb.d/
EXPOSE 3306
