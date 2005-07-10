Subject: RE: about IPon1394
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <200507010852.j618qPb30799@linuxupdserver.utsp.utwente.nl>
References: <200507010852.j618qPb30799@linuxupdserver.utsp.utwente.nl>
Message-Id: <1121030483.6763.11.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 10 14:23:31 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Zhang Yuchen <y.zhang-4@student.utwente.nl>
Cc: 'Niels' <noggin@mac.com>, linux1394-devel@lists.sourceforge.net

On Fri, 2005-07-01 at 10:52 +0200, Zhang Yuchen wrote:
> HI,Niels,
> 
> > Yuchen,
> > I probably should have asked this first:  Which header are 
> > you referring to?  Each layer adds its own header.  Because 
> > IP over 1394 uses both asynchronous streams (for broadcast 
> > packets) and asynchronous transactions (for point to point 
> > data transfers, there are 2 different firewire headers used.  
> > Also, when sending broadcast packets, there is a header for 
> > the GASP format.  Then there is the IP over 1394 headers.
> > Finally, the IP stack puts its headers in there as well 
> > (eth1394 is out of the loop for this though).  The ARP packet 
> > is handled specially because of its special format defined by 
> > RFC 2734 (the "standard" for IP over 1394).
> > 
> I am referring to the "eth1394hdr" see eth1394.h in Linux1394 stack. This
> header is integrated into FireWire packet, so behind the FireWire headers. 
> I think ARP packet is not really related to my question:) Because what I
> want is to deploy a network protocol which uses the source "MAC" of
> "eth1394hdr", and this
> is not based on the normal IPover1394 packet (non-ARP). Then the problem is
> "eth1394hdr" does not contain the source "MAC". So my question is if it is
> possible to
> add source MAC to eth1394hdr. 

Yuchen,
Sorry for the late reply.  If my memory serves me correctly, eth1394hdr
is the structure that is prepended to IP packets as they are send around
Linux's IP stack.  The Linux IP stack (at the time I worked on it) only
allocated 16 bytes for this space and treated as an opaque blob of bits
that only the lower level drivers would interpret.  Because I needed to
put the protocol type and remote GUID ("MAC" address for firewire),
there wasn't room for the local GUID.  I did not investigate the impact
of increasing the size of that area as it was used by other IP driver
code.  I think the original reason is was 16 bytes in size is to allow
for word alignment within that 16 byte array of the normal 6 byte
ethernet MAC addresses.  You may want to bring up the issue of using
that space for "8 byte MAC address" with the maintainers of the core IP
stack.  If there is no problem in increasing the size of that array then
there is no problem adding the source GUID to eth1394hdr.


> 
> Thanks anyway for response. 
> 
> Yuchen 

-- 
Steve Kinneberg





