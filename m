From: Ben Collins <bcollins@debian.org>
Subject: Re: Switch to using sk_buff's for packets
Message-ID: <20040312012010.GA790@phunnypharm.org>
References: <20040311162159.GG29512@phunnypharm.org> <4050F3BA.50808@bitplanet.net>
Mime-Version: 1.0
In-Reply-To: <4050F3BA.50808@bitplanet.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 11 17:56:59 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian H??gsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Mar 12, 2004 at 12:18:18AM +0100, Kristian H??gsberg wrote:
> Ben Collins wrote:
> >I'm about to start working on making use of sk_buff's (like the network
> >uses) for our packets.
> >
> >This will have several advantages. First off is the standard lifetime
> >handling is well defined. We can also make use of the well defined
> >sharing and cloning features (ref counts and shared data) aswell as the
> >queuing and such.
> 
> I haven't worked with sk_buffs before, but looking at skbuff.h I'm not 
> sure I understand how they are useful in the core subsystem.  Most of 
> the fields in struct sk_buff are specific to tcp, ip and ethernet and I 
> dont see how they could be used.  Are you planning to push changes to 
> sk_buff upstream (for example, a struct ieee1394hdr in the mac union), 
> or use it as it is?  Also, struct net_device, struct sock and netfilter 
> fields are never going to be useful, just to name a few.

Two of the main things I am looking at is fragmentation support (useful
for things like ohci1394 having to deal with incoming packets, and
eventually being able to do scattergather on outgoing), and also eth1394
having a 1-1 mapping between it's internal packets and the skb's it
passes to the network layer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



