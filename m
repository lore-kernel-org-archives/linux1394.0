Date: Fri, 25 Dec 2009 19:23:30 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Large packet iso xmit trouble
In-Reply-To: <tkrat.d2d07ba9331af850@s5r6.in-berlin.de>
Message-ID: <tkrat.7bfec67ee7b38d45@s5r6.in-berlin.de>
References: <tkrat.d2d07ba9331af850@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> But another thing that should be tried is to interleave DMA descriptors
> and packet payloads into the same (series of) pages.  Then, the FireWire
> controller's DMA unit has to jump around less between different memory
> locations (read descriptor, read packet, write descriptor's status).

PS: Of course, controllers may prefetch descriptors, then at least the
'read descriptor' part is out of order WRT the other two parts.  Less
likely, but perhaps not entirely impossibly, the latter to parts could
also be executed out of order if not every packet is an interrupt
packet.
-- 
Stefan Richter
-=====-==--= ==-- ==--=
http://arcgraph.de/sr/




