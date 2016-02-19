* Following the instructions [here](https://www.digitalocean.com/community/tutorials/initial-server-setup-with-ubuntu-14-04)
* IMPORTANT! When creating the user, we always name the user **deploy**
* Secure the firewall, follow the instructions [here](https://www.digitalocean.com/community/tutorials/how-to-set-up-a-firewall-using-iptables-on-ubuntu-14-04)
* Ideally your end result should look like this
  * DROP       tcp  --  0.0.0.0/0            0.0.0.0/0            tcp flags:0x3F/0x00
  * DROP       tcp  --  0.0.0.0/0            0.0.0.0/0            tcp flags:!0x17/0x02 state NEW
  * DROP       tcp  --  0.0.0.0/0            0.0.0.0/0            tcp flags:0x3F/0x3F
  * ACCEPT     all  --  0.0.0.0/0            0.0.0.0/0
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:80
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:443
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:25
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:465
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:110
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:995
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:143
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:993
  * ACCEPT     tcp  --  0.0.0.0/0            0.0.0.0/0            tcp dpt:22
* IMPORTANT! Before you log off, open a new terminal and check if you can still ssh in, better yet get another dev to check if he can get in using the appropriate credentials. Failing to check this properly and subsequently locking yourself out is irreversible on platforms like AWS.
