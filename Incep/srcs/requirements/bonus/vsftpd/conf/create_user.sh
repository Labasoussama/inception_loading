#!/bin/bash
useradd -m $FTP_USER
echo "$FTP_USER:$FTP_PASSWD" | chpasswd
usermod -aG $FTP_GROUP $FTP_USER
echo $FTP_USER >> /etc/vsftpd.userlist
mkdir -p /var/run/vsftpd/empty
exec vsftpd /etc/vsftpd.conf



# #!/bin/bash
# mkdir -p /var/run/vsftpd/empty

# adduser --disabled-password --gecos "" "$FTP_USER"
# echo "$FTP_USER:$FTP_PASSWD" | /usr/sbin/chpasswd &>/dev/null

# chown -R $FTP_USER:FT_USER /var/www/html/

# chown -R "$FTP_USER":www-data /var/www/html/

# chmod -R 775 /var/www/html/

# echo "$FTP_USER" > /etc/vsftpd.userlist

# exec vsftpd /etc/vsftpd.conf








# #!/bin/bash
# # # Create user if it doesn't exist
# if ! id "$FTP_USER" &>/dev/null; then
# 	useradd -m -s /bin/bash "$FTP_USER"
# 	echo "$FTP_USER:$FTP_PASSWD" | chpasswd
# 	usermod -aG "$FTP_GROUP" "$FTP_USER"
# 	echo "$FTP_USER" > /etc/vsftpd.userlist
# fi
# # # Ensure secure chroot directory exists
# mkdir -p /var/run/vsftpd/empty
# chmod 755 /var/run/vsftpd/empty
# # # Start vsftpd in foreground
# # exec /usr/sbin/vsftpd /etc/vsftpd.conf
