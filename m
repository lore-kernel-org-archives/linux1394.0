Message-ID: <A11077E28200D51182EA00D0B775525306A57DCF@xin02.india.hp.com>
From: "KR,RAMAPRASAD (HP-India,ex2)" <ramaprasad.kr@hp.com>
Subject: eth1394 and hw-address
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  9 02:26:03 2003
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>
Cc: 'Ramanathan' <rajamd@india.hp.com>

Hi All,

1) The current driver registers the NODEID as the hw-addr. Since the 
NODEID could change across a bus-reset, the arp cache could end up 
being stale. This could cause delays/timeouts at application level. 

Wouldn't it be better to register a unique 6-byte "signature" based on 
the 16 byte hw-address that we recieve in the 1394 ARP packet ?

2) What we have noticed is that in linux, an ARP packet is not
immediately sent after loading the driver or after a bus reset. The XP
sends out an ARP packet immediately after a bus reset. If we can get 
the linux eth1394 driver to send out ARP packets immediately after 
driver load & bus-reset, that would also solve the problem. Then what
is mentioned in #1 may not be required.

We are looking into this. Just wanted to know if others had any comments
on this.

Cheers,
Rampi





