From: Alois Flammensboeck <alois.flamme@gmx.de>
Subject: Finding nodes on Bus
MIME-Version: 1.0
Message-Id: <200402120902.00486.alois.flamme@gmx.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 00:01:00 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
Sorry if this Question was asked before and is now in the repository at 
sourceforge but the listsearch at sourceforge isn't really good.
Now, I'm wondering how I can find other nodes on the bus. I thought I must 
only read at adress 0xFFFFF00000400 on every node to get the config-rom but I 
can only read from the localnode at this address. (So in this case I could 
even use raw1394_get_config_rom)). Can anyone tell me how to scan the bus for 
existing nodes?

Thanks in advance
Alois




