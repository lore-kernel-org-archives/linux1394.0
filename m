Subject: Re: eth1394 updates
From: Mathew Spencer <mxs@adv.sonybpe.com>
In-Reply-To: <1043170091.1617.649.camel@stevek>
References: <1043143462.25980.14.camel@jeckle>
	 <1043170091.1617.649.camel@stevek>
Message-Id: <1043172311.13175.3.camel@jeckle>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 21 09:58:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

This is a fair comment, but at the point of staring the driver work
(10/1/03) there was no packet_per_buffer mode supported in the ISO api.
Dans suggestion at that time was to rip out the code from dv1394 and use
that instead.
Hopefully someone who has more time/understands the ISO api (Dan?) could
spend a small amount of time upgrading the drivers to use it.

Regards,

Mat

On Tue, 2003-01-21 at 17:28, Steve Kinneberg wrote:
> Mat,
> Is there a reason why you made eth1394 OHCI specific?  I was under the
> impression that the Linux 1394 protocol level drivers were trying to
> move away from being specific to any one chip set.  The work that I had
> done to eth1394 to add GASP support reflected this.  Since GASP and
> async streams are not specific to the IPv4 over 1394 specification, they
> really belong in the main Linux 1394 stack.
> 
> Part of the reason I bring this up is that the company I work for will
> need IP over 1394 on embedded systems that do not have OHCI chips in
> them.  That is why I did the changes the way I did.
> 
> With Dan's packet-per-buffer capability in his rawiso code should remove
> much of the worst changes I've done to the ohci1394 code in the patches
> that I've posted to this list.  Hopefully, I'll get to spend some time
> with this in the next couple weeks.  I'll definitely look into using
> Dan's rawiso code.
> 
> If this message comes across harsh, my apologies.  Lets work together on
> this as I believe we both have a mutual interest in seeing this done
> right.
> 
> (Also, on the TODO list for eth1394 is link fragmentation.  I may have
> some preliminary code for that laying around somewhere.)
> 
> 
> On Tue, 2003-01-21 at 02:04, Mathew Spencer wrote:
> > Ok there, as promised I have attached my code for eth1394
> > functionality.  I have not had enough time to tidy the code as I have a
> > number of other commitments at present, but will come back to it again
> > in a couple of weeks.
> > 
> > If anyone is interested, there areas that I am aware need looking into
> > are:
> > 1, The code will not work after a bus_reset.  This is because the
> > node_id's can change as a result of that reset, and the MAC addresses
> > stored in the network layer relate to this MAC address.  The code needs
> > to invalidate any nodes in the ARP tables on an node reset (and I have
> > been unable to work out how to do that)
> > 
> > 2, The eth1394 code keeps a cache of other nodes capabilities and fifo
> > addresses.  This needs to be purged on a bus reset (the code is there,
> > but as yet is untested due to point 1 above not working yet).
> > 
> > 3, The code was developed on an ARM core (ie a little endian chipset). 
> > The code needs a lot of tidying up to make it endian agnostic.  I have
> > tried to do this on the way through, but may have missed out in some
> > places.
> > 
> > 4, The code needs to work with the new ISO api (Dan please?)
> > 
> > Apart from that, additional functionality needs to be added to allow for
> > multicast and broadcast of packets.  The broadcasting should be quite
> > straight forward as the GASP code is already in place.
> > 
> > I have included a patch for ohci1394 to add the configuration rom image
> > required, and have added also included a complete listing of the
> > eth1394.c and .h files as they have changed a lot since the SVN version.
> > 
> > Enjoy,
> > 
> > Mat Spencer
> > 
> > 
> > *************************************************************************
> > The information contained in this message or any of its
> > attachments may be privileged and confidential and intended 
> > for the exclusive use of the addressee. If you are not the
> > addressee any disclosure, reproduction, distribution or other
> > dissemination or use of this communication is strictly prohibited
> > *************************************************************************
> > ----
> > 




