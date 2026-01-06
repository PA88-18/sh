#!/bin/sh
#POC script to compile HAProxy 2.4.18 with LUA 5.4.4 support on RHEL7/CentOS7
#Was run through ansible using roles to copy the required tar.gz files to /tmp/ prior to execution
#prod directories
mkdir /opt/haproxy
mkdir /opt/lua
mkdir /etc/haproxy

#compile LUA
cd /tmp/
tar xvf lua-5.4.4.tar.gz
cd lua-5.4.4/
make INSTALL_TOP=/opt/lua linux install

#compile haproxy
cd /tmp/
tar xvf haproxy-2.4.18.tar.gz
cd haproxy-2.4.18/
make USE_NS=1 USE_TFO=1 USE_OPENSSL=1 USE_ZLIB=1 USE_LUA=1 USE_PCRE=1 USE_SYSTEMD=1 USE_LIBCRYPT=1 USE_THREAD=1 TARGET=linux-glibc LUA_INC=/opt/lua/include LUA_LIB=/opt/lua/lib
make PREFIX=/opt/haproxy install







#HEY: Begin history
   39  ls
   40  cd haproxy-2.4.18/
   41  wget https://www.lua.org/ftp/lua-5.4.4.tar.gz
   42  ls
   43  pwd
   44  cp lua-5.4.4.tar.gz /tmp/haproxy
   45  cd /tmp/haproxy
   46  ls
   47  tar xvf lua-5.4.4.tar.gz
   48  ls
   49  clear
   50  ls
   51  cd lua
   52  ls
   53  cd lua-5.4.4/
   54  ls
   55  make INSTALL_TOP=/opt/lua-5.4.4 linux install
   56  cd ..
   57  ls
   58  cd haproxy-2.4.18/
   59  ls
   60  make USE_NS=1 USE_TFO=1 USE_OPENSSL=1 USE_ZLIB=1 USE_LUA=1 USE_PCRE=1 USE_SYSTEMD=1 USE_LIBCRYPT=1 USE_THREAD=1 TARGET=linux-glibc LUA_INC=/opt/lua-5.4.2/include LUA_LIB=/opt/lua-5.4.2/lib
   61  make USE_NS=1 USE_TFO=1 USE_OPENSSL=1 USE_ZLIB=1 USE_LUA=1 USE_PCRE=1 USE_SYSTEMD=1 USE_LIBCRYPT=1 USE_THREAD=1 TARGET=linux-glibc LUA_INC=/opt/lua-5.4.4/include LUA_LIB=/opt/lua-5.4.4/lib
   62  make PREFIX=/opt/haproxy-2.4.18 install
   63  cd /opt/
   64  ls
   65  cd haproxy-2.4.18/
   66  ls
   67  cd sbin
   68  ls
   69  cd ..
   70  cd share
   71  ls
   72  cd ..
   73  groupadd -g 188 haproxy
   74  useradd -g 188 -u 188 -d /var/lib/haproxy -s /sbin/nologin -c haproxy haproxy
   75  vi /etc/systemd/system/haproxy.service
   76  vi /etc/sysconfig/haproxy-2.4.18
   77  systemctl daemon-reload
   78  systemctl enable haproxy
   79  cd /etc/haproxy
   80  vi /etc/haproxy/haproxy.cfg
   81  mkdir /etc/haproxy
   82  vi /etc/haproxy/haproxy.cfg
   83  service haproxy status
   84  service haproxy start
   85  systemctl status haproxy.service
   86  vi /var/log/messages
   87  sudo vi /etc/haproxy/haproxy.cfg
   88  service haproxy start
   89  service haproxy status
   90  cd /opt
