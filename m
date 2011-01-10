Message-ID: <4D2B2CF7.30602@ladisch.de>
Date: Mon, 10 Jan 2011 16:59:51 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Sending time over serial cable and firewire
References: <alpine.DEB.1.10.1101081743540.9876@org-pc51.fy.chalmers.se>	<4D2B0AFE.8090400@ladisch.de>
	<20110110161014.7e3014c1@stein>
In-Reply-To: <20110110161014.7e3014c1@stein>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, chrony-dev@chrony.tuxfamily.org

Stefan Richter wrote:
> Other methods to propagate the channel number or to avoid having to use a
> channel number could be:
> ...
> Let the transmitter write IEC 61883-1 FCP request datagrams to the
> FCP_REQUEST register on each listener or on each potential listener.
> These requests need to be unicast write requests and they must not look
> like AV/C requests.

There is a vendor-specific AV/C request (00).

Making broadcast writes to the FCP_COMMAND register is explicitly
allowed by the spec.

> However, all these methods are surely overengineered.

Broadcasting and listening for an AV/C request would be less effort than
doing this with iso packets.


Regards,
Clemens



