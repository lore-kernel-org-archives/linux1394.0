Message-ID: <4CA3380A.2080403@s5r6.in-berlin.de>
Date: Wed, 29 Sep 2010 14:58:50 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: new quirks for [1106:3044]
References: <Pine.SOL.4.33.1009282300320.6391-100000@venice.tip.CSIRO.AU>
	<4CA250EC.7090403@s5r6.in-berlin.de>
	<20100928233512.GB1097@mayhem.atnf.CSIRO.AU>
In-Reply-To: <20100928233512.GB1097@mayhem.atnf.CSIRO.AU>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vincent McIntyre <vincent.mcintyre@csiro.au>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Vincent McIntyre wrote:
> I was reporting this in relation to https://bugs.launchpad.net/bugs/550010 -
> may I ask a question about that problem?
> 
> I thought the problems I was having might be related to the cycle timer handling.
> However I get the same results on 2.6.32-25-generic and "2.6.36-999-generic".
> Here's the dmesg spew I get from the latter:
> [  107.955237] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  107.958448] firewire_ohci: isochronous cycle too long
> [  107.958786] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  107.961072] firewire_ohci: isochronous cycle too long
> [  107.961410] firewire_core: phy config: card 0, new root=ffc1, gap_count=5
> [  107.965072] firewire_ohci: isochronous cycle too long
> [  107.967696] firewire_ohci: isochronous cycle too long

This is unrelated to the cycle timer register access issue that is being
tested by the test_cycle_time utility and for which firewire-ohci of 2.6.34
and later has a workaround.

"isochronous cycle too long" interrupt events happen if the current root node
(if only two nodes are present, then node ffc1) does not send cycle start
packets in a timely manner.  This in turn may happen either because of a
problem with that root node, or because one of the nodes prevents bus
arbitration for too long (e.g. by sending defectively long packets).

Thanks for the bug tracker link; I commented there at
https://bugs.launchpad.net/ubuntu/+source/linux/+bug/550010/comments/10 .
The debug parameter which I mention there could perhaps shed some more light
on this.
-- 
Stefan Richter
-=====-==-=- =--= ===-=
http://arcgraph.de/sr/



