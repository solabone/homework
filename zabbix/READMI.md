### Zadanie 1
![Adminka](zabbix_adm.png)
```shell
apt install postgresql
wget https://repo.zabbix.com/zabbix/8.0/release/ubuntu/pool/main/z/zabbix-release/zabbix-release_latest_8.0+ubuntu26.04_all.deb
dpkg -i zabbix-release_latest_8.0+ubuntu26.04_all.deb
apt update 
apt install zabbix-server-pgsql zabbix-frontend-php php8.5-pgsql zabbix-apache-conf zabbix-sql-scripts
sudo -u postgres psql -c "CREATE USER zabbix WITH PASSWORD '123456789';"
sudo -u postgres psql -c "CREATE DATABASE zabbix OWNER zabbix;"
zcat /usr/share/zabbix/sql-scripts/postgresql/server.sql.gz | sudo -u zabbix psql zabbix
sed -i 's/# DBPassword=/DBPassword=123456789/g' /etc/zabbix/zabbix_server.conf
sudo a2enmod proxy proxy_fcgi
systemctl restart zabbix-server zabbix-agent apache2 php8.5-fpm
systemctl enable zabbix-server zabbix-agent apache2 php8.5-fpm
```
### Zadanie 2
![Hosts](Hosts.png)
![Log](Log.png)
![Latestdata](Latestdata.png)
