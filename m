Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
From: Mark Knecht <markknecht@attbi.com>
In-Reply-To: <20030529030724.GE4123@phunnypharm.org>
References: <20030528224459.GV4123@phunnypharm.org>
	 <1054166192.1229.126.camel@stevek> <20030528233449.GW4123@phunnypharm.org>
	 <1054170802.1230.223.camel@stevek> <20030529003930.GZ4123@phunnypharm.org>
	 <1054176785.3572.105.camel@localhost.localdomain>
	 <20030529022057.GA4123@phunnypharm.org>
	 <1054178417.3572.117.camel@localhost.localdomain>
	 <20030529025047.GC4123@phunnypharm.org>
	 <1054180642.4389.1.camel@Wizard.knechthome.com>
	 <20030529030724.GE4123@phunnypharm.org>
Message-Id: <1054181132.4389.4.camel@Wizard.knechthome.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 21:06:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394 <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-05-28 at 20:07, Ben Collins wrote:
> On Wed, May 28, 2003 at 08:57:22PM -0700, Mark Knecht wrote:
> > On Wed, 2003-05-28 at 19:50, Ben Collins wrote:
> > 
> > > I took used to have this misunderstanding.
> > > 
> > > However, you are assuming that we send data to the SBP-2 device and we
> > > read data from it. That's not the case. We send the device requests, and
> > > it performs reads/writes to host memory at our request. E.g. we request
> > > a block read, and tell it the address on our side that it can write
> > > to...then it writes the data we want there and acks the completion.
> > > Likewise when we want to send data to the SBP-2 device, we put it in
> > > host memory and send the address to the SBP-2 device, then it initiates
> > > a read from that address in chunks that it can handle.
> > > 
> > > So the max_payload_size is basically what we use to tell the SBP-2
> > > device the max that _we_ can handle. The SBP-2 device will never
> > > read/write more than it can handle, or more than we can handle. Since we
> > > never initiate block reads/writes from the host, we don't have to worry
> > > about what the SBP-2 device can handle.
> > > 
> > > 
> > > Ben
> > 
> > Ben,
> >    Who handles topology limitations of the bus? (I.e - a slow device in
> > the middle which then limits the size of the packet.) Do you do that in
> > the request? Or does the SBP2 device do that when it executes the
> > request?
> 
> The SBP-2 device knows the topology, so it can determine this. It's a
> valid IEEE-1394 device. Since it initiates block reads/writes to/from a
> device (us) it needs to take this into consideration. Being users of the
> SBP-2 device requires us to report our actual payload max (or a forced
> lower max if we want) which can differ from the topology (must be equal
> to or lower according the SBP-2 spec).

Cool. Thanks for the clarification. That probably makes the most sense
as I suppose it's technically possible to give the SPB2 device a bus
address other than your own at which to execute the request.

Cheers,
Mark




