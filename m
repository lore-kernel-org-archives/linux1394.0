Message-ID: <4A94475E.1040505@s5r6.in-berlin.de>
Date: Tue, 25 Aug 2009 22:19:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Ricoh R5C832, any known problems with new stack?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<4A7CB515.9080802@s5r6.in-berlin.de>
	<4A9405B2.5030606@cam.ac.uk>	<4A9411A4.7070100@s5r6.in-berlin.de>	<4A941500.7020209@cam.ac.uk>
	<4A94190D.7030006@cam.ac.uk>	<Prayer.1.3.1.0908251806050.31621@hermes-2.csi.cam.ac.uk>	<4A942897.3020502@s5r6.in-berlin.de>
	<4A942EB1.3040808@cam.ac.uk> <4A943837.7080700@cam.ac.uk>
In-Reply-To: <4A943837.7080700@cam.ac.uk>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Cameron <jic23@cam.ac.uk>
Cc: linux1394-devel@lists.sourceforge.net

Jonathan Cameron wrote:
> I think this another one for your non dual buffer supporting chips
> list.  I applied exactly the same test fix (set it to false) as you
> suggested for a similar case ( the one that sparked the broken OHCI 1.1 chip
> thread) a few weeks back and now everything seems
> to be working fine.

What is the identification of this chip according to "lspci -nn"?

Also, could you please test for a while whether it works reliably with 
dual-buffer forced off?  Also, could you re-run the original driver 
later to check whether dual-buffer enabled repeatedly causes failure?
(Just to make sure it wasn't a one-off thing, healed by reboot or 
something.)
-- 
Stefan Richter
-=====-==--= =--- ==--=
http://arcgraph.de/sr/



