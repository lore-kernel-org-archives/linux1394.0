From: Ben Collins <bcollins@debian.org>
Subject: Re: Switch to using sk_buff's for packets
Message-ID: <20040311170244.GH29512@phunnypharm.org>
References: <20040311162159.GG29512@phunnypharm.org> <1079024982.6045.131.camel@stevek.sncorp.intranet.com>
Mime-Version: 1.0
In-Reply-To: <1079024982.6045.131.camel@stevek.sncorp.intranet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 11 09:38:10 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

> > This will be gradual at first. Eventually, I think it will help the
> > eth1394 driver since it wont have to convert between skb's and packet
> > struct's.
> 
> Packet fragmentation will still be less than optimal until the low level
> drivers can handle packets whose contents are split across discontiguous
> chunks of memory.  Handling discontiguous memory will also deal with
> packets that cross page boundaries.

Internally we can make use of skb fragments. Then the ohci1394/pcilynx
drivers can do skb_linearize() if until they can support the
fragmentation.

I think I am going to merge this into the trunk a little at a time.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



