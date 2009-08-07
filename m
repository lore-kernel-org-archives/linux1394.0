Message-ID: <4A7CB515.9080802@s5r6.in-berlin.de>
Date: Sat, 08 Aug 2009 01:13:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Another broken OHCI 1.1 chip. Remove dual buffer code from
	firewire-ohci?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>
In-Reply-To: <4A7C34A6.3030306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> So, really, how many OHCI 1.1 chips with /working/ dual buffer 
> implementation are there at all?
> 
> I have got:
>   - TI TSB82AA2 -- seems to work in dual buffer IR mode,
>   - TI TSB43AB22(A) -- the one with the bug related to descriptor
>     addresses above 2 GB, but I haven't tested it yet myself
>     without the quirk fix on a machine with high-mem allocations,
>   - ALi M5271 -- can't test it yet because we need to fix
>     http://bugzilla.kernel.org/show_bug.cgi?id=10935 first,
>   - JMicron JMB381 -- seems to work in dual buffer IR mode.

   - VIA VT6307 in OHCI 1.1 mode which worked too until the
     motherboard died (used with an x86-32 kernel)
-- 
Stefan Richter
-=====-==--= =--- -=---
http://arcgraph.de/sr/



