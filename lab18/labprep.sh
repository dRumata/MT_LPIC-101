#!/bin/bash
sudo groupadd users
sudo groupadd sales
sudo groupadd marketing
sudo groupadd account
sudo useradd -m -G users,account linda
sudo useradd -m -G users,sales laura
sudo useradd -m -G users,marketing carol
echo "linda:redhat" | sudo chpasswd
echo "laura:redhat" | sudo chpasswd
echo "carol:redhat" | sudo chpasswd
