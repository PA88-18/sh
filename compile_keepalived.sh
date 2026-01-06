#!/bin/sh

#prod directories
mkdir /usr/local/keepalived

cd /tmp/
tar xvf keepalived-2.2.7.tar.gz
cd keepalived-2.2.7
./configure --prefix=/usr/local/keepalived
make
make install