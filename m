From: Ben Collins <bcollins@debian.org>
Subject: Re: [SVN-Commits] rev 941 - trunk branches/linux-2.4
Message-ID: <20030529025047.GC4123@phunnypharm.org>
References: <20030528223516.GU4123@phunnypharm.org> <1054164750.1229.87.camel@stevek> <20030528224459.GV4123@phunnypharm.org> <1054166192.1229.126.camel@stevek> <20030528233449.GW4123@phunnypharm.org> <1054170802.1230.223.camel@stevek> <20030529003930.GZ4123@phunnypharm.org> <1054176785.3572.105.camel@localhost.localdomain> <20030529022057.GA4123@phunnypharm.org> <1054178417.3572.117.camel@localhost.localdomain>
Mime-Version: 1.0
In-Reply-To: <1054178417.3572.117.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed May 28 20:45:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, linux1394 <linux1394-devel@lists.sourceforge.net>

On Wed, May 28, 2003 at 08:20:17PM -0700, Steve Kinneberg wrote:
> On Wed, 2003-05-28 at 19:20, Ben Collins wrote:
> > > in 1394a (the original 1394 spec didn't have a max_rec field and the max
> > > packet size was locked to the data speed).  In fact, I have been using
> > > an OHCI card that supports S400 speeds but can only handle 1024 byte
> > > packets (it's been quite handy in testing link fragmentation).
> > 
> > Same here. My old TI card handles S400, but only a max_rec of 1024, and
> > SBP-2 handles that fine.
> 
> The host side is covered by grabbing the max_rec field in the csr
> (that's what the min() operation is taking care of).  The problem can
> pop up if someone makes a SPB2 hardrive that communicates at S400 but
> only handles 1024 byte packets.  Too bad the SBP2 emulation driver
> mentioned in another thread doesn't exist yet, it'd be handy in testing
> this condition.

I took used to have this misunderstanding.

However, you are assuming that we send data to the SBP-2 device and we
read data from it. That's not the case. We send the device requests, and
it performs reads/writes to host memory at our request. E.g. we request
a block read, and tell it the address on our side that it can write
to...then it writes the data we want there and acks the completion.
Likewise when we want to send data to the SBP-2 device, we put it in
host memory and send the address to the SBP-2 device, then it initiates
a read from that address in chunks that it can handle.

So the max_payload_size is basically what we use to tell the SBP-2
device the max that _we_ can handle. The SBP-2 device will never
read/write more than it can handle, or more than we can handle. Since we
never initiate block reads/writes from the host, we don't have to worry
about what the SBP-2 device can handle.


Ben

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



