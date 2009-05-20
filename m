Date: Wed, 20 May 2009 14:11:23 -0400
From: Jay Fenlason <fenlason@redhat.com>
Subject: Re: [RFC PATCH] firewire-ipv4
Message-ID: <20090520181123.GB1117@redhat.com>
References: <20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4A144057.4050501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, May 20, 2009 at 07:39:35PM +0200, Stefan Richter wrote:
> Jay Fenlason wrote:
> >+	netdev = alloc_netdev ( sizeof(*priv), "fw-ipv4-%d", ipv4_init_dev );
> 
> A question about the most crucial aspect of the driver. :-)

About a snap decision I made to make it obvious to myself which
network device was the one I should go and ifconfig.

> How do we best use the 16 bytes of netdev->name?  I would suggest 
> "firewire%d".  Or will there be a pressing need to distinguish these 
> interfaces from those of a hypothetical future IPv6-over-1394 driver? 
> (If such a driver will require separate interfaces at all.)

As a wild guess, the IPv6-over-FireWire driver would most likely be a
modification to fw-ipv4.c (and a rename).  But I haven't read the
applicable specs, so I could be wildly wrong.  If IPv4 and IPv6 share
the netdev, I'll agree that "firewire%d" is the obvious choice.  Until
then, how about "firewire-ipv4-%d"?  That's exactly 16 characters, and
if someone has a machine with more than 99 firewire interfaces on it,
they deserve what they get.  Or does the last byte have to be '\0'?
"firew-ipv4-%d"?  "ipv4firewire%d"?  "jay%d"?  Hmm.  Now I'm
getting silly.

> We should make it very obvious to users which kind of plug is associated 
> with this network interface.  "fw" could mean other things.  People 
> could mistake it for some kind of personal firewall.

Or the firmware delivery network.

> The by far biggest bug of eth1394 is that it names its interfaces eth%d. 
> Consequently, distributors blacklisted the driver because people where 
> confused, and networking configuration was seriously messed up when 
> hardware initialization order changed.  (Apparently distributors never 
> had the idea to get in touch with the driver maintainers to request a 
> better name template for eth1394's interfaces.)

That would've been too much like work. :-) Most likely they discovered
the problem late in their release cycle and took the quick-n-easy
fix...

I don't actually care much what we call it, although I'd like to avoid
"eth%d" for the reasons you described above, and calling it "wlan%d"
would just be evil.  I like having firewire in the name, and some
indication that it's an IPv4-only interface, but anything that
everyone else can agree on is fine with me.

			-- JF



