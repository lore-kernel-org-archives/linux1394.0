Message-Id: <200402291346.i1TDkJ79014195@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Solid hang with r1174
In-Reply-To: <1078053256.8739.2.camel@paragon.slim>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb 29 05:59:00 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gtm.kramer@inter.nl.net
Cc: linux1394-devel@lists.sourceforge.net

On 29 Feb, Jurgen Kramer wrote:
> I just tried r1174 to see if it would fix my
> troublesome CD-RW drive. Loading ohci1394 results
> in a solid hang, the type where you have to hold
> the power button for 4 seconds...

Could be the kernel panic in interrupt that I see:
Subject 'trunk drivers freeze during/after init'
-- 
Stefan Richter
-=====-=-=-- --=- ===-=
http://arcgraph.de/sr/




