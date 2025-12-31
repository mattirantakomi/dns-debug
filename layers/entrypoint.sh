#!/usr/bin/env bash

_term() {
  echo "TERM"
  pkill tcpdump
  pkill dig
  pkill ping
  exit 0
}

trap _term TERM

echo "nameserver 1.1.1.1" > /etc/resolv.conf

MYIP=$(ifconfig eth0 | grep inet | awk '{ print $2 }')
tcpdump -v -i any -An not arp and src or dst $MYIP &

while true; do
  echo "----------------------------------------------------"
  date
  echo "----------------------------------------------------"  
  for HOSTI in ip.jes.fi www.google.com www.telia.fi www.dna.fi www.hetzner.de www.oikotie.fi a.fi b.fi c.fi; do
    # cloudflare google.com quad9 unfiltered.joindns4.eu 
    for RESOLVER in 1.1.1.1 8.8.8.8 9.9.9.9 86.54.11.100; do
      dig $HOSTI @$RESOLVER +udp
      dig $HOSTI @$RESOLVER +tcp      
    done
  done
  echo
  echo "----------------------------------------------------"  
  echo  
  sleep 1
done

wait $!
