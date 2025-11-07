FROM debian:11

COPY ./conf/init_db.sh /init_db.sh

RUN apt-get update && apt-get install -y mariadb-server && chmod +x init_db.sh

COPY ./conf/mariadb.cnf /etc/mysql/mariadb.conf.d/50-server.cnf

RUN chmod 644 /etc/mysql/mariadb.conf.d/50-server.cnf

ENTRYPOINT ["bash", "init_db.sh"]
