Message-ID: <47AABA49.4040508@s5r6.in-berlin.de>
Date: Thu, 07 Feb 2008 08:59:05 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire-core: bugs in the topology code and in device parsing
References: <47A61A7F.5070601@s5r6.in-berlin.de>
	<47AAB80C.1080506@s5r6.in-berlin.de>
In-Reply-To: <47AAB80C.1080506@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I wrote:
> Right now I see two ways to fix this:
> 
>   - Reform quick series of "node removed"..."node added" events into a
>     "node updated" event.
> 
>   - Add a new temporary fw_device state, "connection lost".
[...]
> The latter way seems more attractive to me because I have a clearer
> picture how to implement it and because it adds additional value:  For
> example, if you have a daisy chain of devices A--B--C, you could remove
> B and quickly plug C into A and not loose C's fw_device.

The latter and maybe even the former way would change the semantics of
the update() though.  After such a change, the device could have been
gone through a power reset before the update(), either due to
temporarily loosing bus power, or due to self power being cycled.
Firewire-sbp2 can handle this easily.  But would userspace clients need
to differentiate between mere bus reset and a device power reset?
-- 
Stefan Richter
-=====-==--- --=- --===
http://arcgraph.de/sr/



