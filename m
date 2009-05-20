Message-ID: <4A14712B.9070608@s5r6.in-berlin.de>
Date: Wed, 20 May 2009 23:07:55 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [RFC PATCH] firewire-ipv4
References: <20090508220910.GA12374@redhat.com>
	<4A144057.4050501@s5r6.in-berlin.de>
	<20090520181123.GB1117@redhat.com>
In-Reply-To: <20090520181123.GB1117@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> On Wed, May 20, 2009 at 07:39:35PM +0200, Stefan Richter wrote:
>> How do we best use the 16 bytes of netdev->name?  I would suggest 
>> "firewire%d".  Or will there be a pressing need to distinguish these 
>> interfaces from those of a hypothetical future IPv6-over-1394 driver? 
>> (If such a driver will require separate interfaces at all.)
> 
> As a wild guess, the IPv6-over-FireWire driver would most likely be a
> modification to fw-ipv4.c (and a rename).  But I haven't read the
> applicable specs, so I could be wildly wrong.  If IPv4 and IPv6 share
> the netdev, I'll agree that "firewire%d" is the obvious choice.  Until
> then, how about "firewire-ipv4-%d"?  That's exactly 16 characters, and
> if someone has a machine with more than 99 firewire interfaces on it,
> they deserve what they get.  Or does the last byte have to be '\0'?

We cannot exceed 15 characters plus \0.  All the functions in 
net/core/dev.c require this for the name template as well as the actual 
name.  See especially dev_valid_name():
http://lxr.linux.no/linux+v2.6.29/net/core/dev.c#L753

BTW, Mac OS X calls the interfaces "fw%d" and shares them between IPv4 
and IPv6.  Ethernet and WLAN interfaces are both called "en%d" on OS X.
Of course the particular interface names on OS X are much less important 
than under Linux since the users/ admins almost only ever see how the 
GUI calls these interfaces, i.e. "Ethernet (integrated)", "FireWire 
(integrated)", "AirPort" etc..

Let's assume that two years from now (OK, five years), somebody actually 
sits down and implements IPv6-over-1394 support.  I suppose people would 
like it best then if they could configure the same networking interface 
freely for IPv4 and/or v6.  Would be good if even the driver module name 
didn't change.

[Another unrelated observation:  OS X 10.4 sets an MTU of 2030 here, not 
RFC 2734's default 1500.  It's an S400 interface.]
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



