Message-ID: <4B5DA75F.2060609@ladisch.de>
Date: Mon, 25 Jan 2010 15:14:55 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de> <4B5976DF.4020301@ladisch.de>
	<alpine.DEB.1.10.1001221100570.22769@org-pc51.fy.chalmers.se>
	<alpine.DEB.1.10.1001231224320.23926@org-pc51.fy.chalmers.se>
	<4B5B18D6.9030101@s5r6.in-berlin.de>
In-Reply-To: <4B5B18D6.9030101@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> What if we simply remove all of the cycle64seconds and bus_seconds
> related code from the stack?  The only consumer is --- and from what I
> can tell, ever will be --- the Bus_Time CSR response handler.
> ...
> firewire-core's read support (though currently buggy) is utterly useless
> as long as there is
>   - no write support in firewire-core,
>   - no bus manager present which updates Bus_Time when the cycle master
>     role is handed over to a different node.

In other words, the current implementation returns values that look
correct, but that are not in some cases.  (This is somewhat similar
to the cycle timer register issues.)

It would be better to not implement Bus_Time at all so that no
application actually tries to rely on it.

> BTW, the spec does not /require/ bus managers to set Bus_Time.

Then removing Bus_Time support makes the stack _more_ spec compliant.


Best regards,
Clemens



