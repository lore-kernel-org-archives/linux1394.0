From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <200402120902.00486.alois.flamme@gmx.de>
Subject: Re: Finding nodes on Bus
Message-ID: <21242.1076575089@www51.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 00:40:02 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

> Hi, 
> Sorry if this Question was asked before and is now in the repository at  
> sourceforge but the listsearch at sourceforge isn't really good. 
> Now, I'm wondering how I can find other nodes on the bus. I thought I must

>  
> only read at adress 0xFFFFF00000400 on every node to get the config-rom 
> but I  
> can only read from the localnode at this address. (So in this case I could

> even use raw1394_get_config_rom)). Can anyone tell me how to scan the bus 
> for existing nodes? 
>  
> Thanks in advance 
> Alois 
>  
 
Try raw1394_get_port_info(), and then for every port
raw_1394_get_nodecount(). 
raw1394.h is your friend :-) 
 
Bye 
Alex 
>  

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




