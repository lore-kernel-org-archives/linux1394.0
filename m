From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
MIME-Version: 1.0
References: <200402121003.44766.alois.flamme@gmx.de>
Subject: Re: Finding nodes on Bus
Message-ID: <26398.1076657055@www28.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 23:27:00 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

> > Try raw1394_get_port_info(), and then for every port 
> > raw_1394_get_nodecount(). 
>  
> That is clear but where can I find Vendor-Id's and the Node-Names from 
> these  
> nodes like I can get it from config rom for the local node and like i can 
> see it on /proc/bus/ieee1394/devices ? 
>  
> Bye  
> Alois 
>  
 
I use the following to get the guid: 
octlet_t o=0; 
int res=raw1394_read(handle, node_id, addr, sizeof(o),(quadlet_t*) &o); 
 
Here you can find a complete example of listing all busses and nodes and
vendor name lookup: 
 
http://webcvs.kde.org/cgi-bin/cvsweb.cgi/kdebase/kcontrol/view1394/ 
(it's part of KDE 3.2) 
 
Bye 
Alex 
 

-- 
GMX ProMail (250 MB Mailbox, 50 FreeSMS, Virenschutz, 2,99 EUR/Monat...)
jetzt 3 Monate GRATIS + 3x DER SPIEGEL +++ http://www.gmx.net/derspiegel +++




