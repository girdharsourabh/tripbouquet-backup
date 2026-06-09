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
ls
ls -lrt
pwd
view tripbouquet-key.pem 
whoami
aws s3
aws s3 cp ./* s3://filesdownloadtemp/ --recursive
aws cp /home/ec2-user/s3://filesdownloadtemp/ --recursive
aws cp /home/ec2-user/ s3://filesdownloadtemp/ --recursive
aws s3 cp /home/ec2-user/ s3://filesdownloadtemp/ --recursive
ls -l
top
ps -ef | grep java
su -
sudo su
cat /etc/os-release | head -2
sudo ss -tlnp
sudo systemctl list-units --type=service --state=running   | grep -Ei 'nginx|apache|httpd|php|mysql|maria|postgres|mongo|redis|docker'
sudo docker ps 2>/dev/null || echo "no docker"
df -h /
sudo du -sh /var/www /home /opt /srv /var/lib/mysql /var/lib/postgresql /var/lib/mongodb 2>/dev/null
sudo ss -tnp | grep -i java
sudo ps -eo pid,user,args | grep '[j]ava'
sudo ls -la /opt
sudo grep -riE 'jdbc:|datasource|mongodb://|spring\.datasource|hibernate\.connection\.url'   /opt /home /etc 2>/dev/null   --include=*.properties --include=*.yml --include=*.yaml --include=*.xml   | grep -viE 'example|#.*jdbc' | head -40
aws ec2 create-snapshot   --volume-id vol-0aa485e8899cbc090   --description "tripbouquet final backup $(date +%F)"   --tag-specifications 'ResourceType=snapshot,Tags=[{Key=Name,Value=tripbouquet-final}]'
echo "test $(date)" | aws s3 cp - s3://filesdownloadtemp/_backup/test.txt && echo "S3 WRITE OK"
sudo grep -iE 'username|password|jdbc\.(productiondb|commission)'   /opt/tomcat9/webapps/travlogy_ws/WEB-INF/classes/application-tripbouquet.properties
which mysqldump mysql 2>/dev/null || echo "NO mysql client"
sudo du -sh /travlogy /opt/tomcat9/webapps /opt/tomcat9/conf /etc/httpd 2>/dev/null
ls -la /etc/systemd/system/ | grep -iE 'tomcat|travlogy|flight|tbo|catalina'
cat /etc/rc.local 2>/dev/null
sudo du -h --max-depth=1 /travlogy 2>/dev/null | sort -hr | head -20
systemctl list-unit-files | grep -iE 'tomcat|travl|tbo|flight'
sudo crontab -l 2>/dev/null
sudo grep -rsl 'TBOProcess\|FlightProcessWS\|catalina\|startup.sh' /etc /root /home /travlogy 2>/dev/null | head
{   echo "### date"; date;   echo "### os"; cat /etc/os-release;   echo "### PROCESSES (launch commands for the 2 manual java services)"; sudo ps -eo pid,user,args;   echo "### listening"; sudo ss -tlnp;   echo "### root crontab"; sudo crontab -l 2>/dev/null;   echo "### tomcat init script"; sudo cat /etc/rc.d/init.d/tomcat;   echo "### apache ssl/proxy/vhost config"; sudo grep -riE 'SSLCertificate|ServerName|DocumentRoot|ProxyPass' /etc/httpd 2>/dev/null; } | aws s3 cp - s3://filesdownloadtemp/_backup/runtime-metadata-$(date +%F).txt
