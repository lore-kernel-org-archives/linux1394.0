Subject: Re: Finding nodes on Bus
From: Steve Kinneberg <kberg@[66.93.44.164]>
In-Reply-To: <200402121003.44766.alois.flamme@gmx.de>
References: <200402120902.00486.alois.flamme@gmx.de>
	 <21242.1076575089@www51.gmx.net>  <200402121003.44766.alois.flamme@gmx.de>
Message-Id: <1076601288.3848.10.camel@dell.kberg.us>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 12 07:57:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alois Flammensboeck <alois.flamme@gmx.de>
Cc: Alexander Neundorf <a.neundorf-work@gmx.net>, linux1394-devel@lists.sourceforge.net

On Thu, 2004-02-12 at 01:03, Alois Flammensboeck wrote:
> > Try raw1394_get_port_info(), and then for every port
> > raw_1394_get_nodecount().
> 
> That is clear but where can I find Vendor-Id's and the Node-Names from these 
> nodes like I can get it from config rom for the local node and like i can see 
> it on /proc/bus/ieee1394/devices ?

If you look for a set of messages from Ben and myself sent on February
2, with the subject "Re: libraw1394 config rom update patches - take 2",
you will find that 2 of them have a file attached called csr_dump.c.  It
will dump the complete ConfigROM contents of all attached nodes.  I
recommend using the version in Ben's email.  To build it, you will need
a copy of csr1212.c and csr1212.h from the trunk line of the kernel code
and link it against libraw1394 version 0.10.0.

Hope it helps.

> 
> Bye 
> Alois
> 
> 
> 
> -------------------------------------------------------
> SF.Net is sponsored by: Speed Start Your Linux Apps Now.
> Build and deploy apps & Web services for Linux with
> a free DVD software kit from IBM. Click Now!
> http://ads.osdn.com/?ad_id=1356&alloc_id=3438&op=click
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel
> 




