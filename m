Message-ID: <20030116122944.53198.qmail@web12006.mail.yahoo.com>
From: Bradley Klinkradt <b_klinkradt@yahoo.com>
Subject: Re: Packet per buffer mode
In-Reply-To: <1042656546.1617.586.camel@stevek>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 16 04:30:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: dmaas@maasdigital.com, mxs@adv.sonybpe.com, linux1394-devel@lists.sourceforge.net

The reason that GASP is used for address resolution is
that async streams are defined as the broadcast
mechanism for IP over 1394.  Therefore, broadcast IP
packets will travel via asyc streams, so the buffer
should be large enough to handle the largest IP
broadcast packet.  The size of this packet can be no
larger than the MREC field advertised by the targeted
node, and the capabilities of the sending node.  I
guess a thought should also be spared for nodes that
are required to forward these packets.  

Cheers,
Brad

--- Steve Kinneberg <kinnebergsteve@acmsystems.com>
wrote:
> On Wed, 2003-01-15 at 10:09, Dan Maas wrote:
> > > 2.  The eth1394 driver will only need
> approximately 40 bytes for the ARP
> > > packet that gets sent via an async stream, so
> according to your
> > > statments I only need data buffer size to be 64.
>  However, it is
> > > possible for a larger async packet to be
> received on the async stream
> > > channel that is intended for a different
> protocol, but the eth1394
> > > driver doesn't know that until it parses the
> GASP header.  What would
> > > happen if a packet larger than 64 bytes were to
> be received in this
> > > case?  Should I instead allocate a buffer large
> enough to receive the
> > > largest possible size?  With 1394b cards coming
> out that support S800
> > > speeds, would I need a 16k buffer for 64 bytes
> of data?
> > 
> > I can't see any way around the buffer requirement
> - if there isn't
> > enough space in the buffer for a large incoming
> packet, the OHCI card
> > will drop the excess data and you won't be able to
> get it back later.
> > 
> > 16K is a pretty small buffer even by ethernet
> standards - when I work
> > with video streams I routinely use multi-megabyte
> DMA buffers :)
> 
> Most of the IP datagrams that get sent via eth1394
> actually use async
> block write requests.  The async streams are just
> used for ARP requests
> and responses. 
> 
> > 
> > The OHCI hardware has a limited ability to accept
> or reject packets
> > based on the 'tag' and 'sync' fields of the
> isochronous header... Does
> > GASP make any use of these fields?
> 
> For async streams, when the tag field is 0, the
> packet contains
> unformatted data.  When the tag field is 3, the
> packet contains GASP
> format data.  The sync field is reserved for future
> standardization and
> is current set to 0 for GASP format packets.  The
> GASP format is really
> just an extended header for the actual data.
> 
> > 
> > Regards,
> > Dan
> 
> Maybe the multiplexer/demultiplexer code would be a
> good idea for
> supporting the broadcast channel that's added in
> 1394a.  It could
> allocate the maximum sized buffer needed to handle
> the local node's max
> packet size.   A protocol driver could register the
> GASP format that
> it's looking for and when a matching packet is
> received a callback
> function could be called with the appropriate data.
> 
> Thanks,
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
> 
> 
> 
>
-------------------------------------------------------
> This SF.NET email is sponsored by: A Thawte Code
> Signing Certificate 
> is essential in establishing user confidence by
> providing assurance of 
> authenticity and code integrity. Download our Free
> Code Signing guide:
>
http://ads.sourceforge.net/cgi-bin/redirect.pl?thaw0028en
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
>
https://lists.sourceforge.net/lists/listinfo/linux1394-devel


__________________________________________________
Do you Yahoo!?
Yahoo! Mail Plus - Powerful. Affordable. Sign up now.
http://mailplus.yahoo.com



