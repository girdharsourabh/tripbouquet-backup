sudo su
cd /etc/httpd/conf.d
ls
vi tripbouquet.com.conf 
ls -l /etc/ssl/tripbouquet/
ls -l /etc/ssl
ls -l /etc/ssl/tripbouquet/
find /etc/ssl/tripbouquet/ -name "*.csr" 2>/dev/null
ls /etc/ssl/csr/
ls /etc/pki/tls/private/
ls /etc/httpd/ssl/
ls /etc/ssl/private/
find / -name "*.csr" 2>/dev/null
cd /home/ec2-user/
ls
zip tripb_csr.zip tripbouquet.com.csr 
ls
sudo su
ps -ef | grep tomcat
sudo su
cd /travlogy/logs/
ls -lrth *hotel*
vim tbo_hotel_bookings.log.2024-04-14
vim tbo_hotel_bookings.log.2024-08-25
tbo_hotel_bookings.log.2025-03-22
vim tbo_hotel_bookings.log.2025-03-22
vim /travlogy/logs/tbo_hotel_bookings.log.2025-03-22
cd /travlogy/conf
ls
vi Queries_tbo.Properties 
