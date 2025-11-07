FROM debian:11

WORKDIR /var/www/html/

RUN apt update -y && apt upgrade -y && \
	apt install vsftpd -y && \
	mkdir -p /var/run/vsftpd/empty && \
	chown root:root /var/run/vsftpd/empty && \
	chmod 755 /var/run/vsftpd/empty

COPY conf/vsftpd.conf /etc/vsftpd.conf

COPY conf/create_user.sh /

CMD [ "/bin/bash", "/create_user.sh" ]
