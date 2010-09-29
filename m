Message-ID: <4CA33C02.90604@s5r6.in-berlin.de>
Date: Wed, 29 Sep 2010 15:15:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: new quirks for [1106:3044]
References: <Pine.SOL.4.33.1009282300320.6391-100000@venice.tip.CSIRO.AU>
	<4CA250EC.7090403@s5r6.in-berlin.de>
	<20100928233512.GB1097@mayhem.atnf.CSIRO.AU>
	<4CA3380A.2080403@s5r6.in-berlin.de>
In-Reply-To: <4CA3380A.2080403@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Vincent McIntyre <vincent.mcintyre@csiro.au>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Vincent McIntyre wrote:
>> I get the same results on 2.6.32-25-generic and "2.6.36-999-generic".
[...]
> "isochronous cycle too long" interrupt events happen if the current root node
> (if only two nodes are present, then node ffc1) does not send cycle start
> packets in a timely manner.  This in turn may happen either because of a
> problem with that root node, or because one of the nodes prevents bus
> arbitration for too long (e.g. by sending defectively long packets).

A single "isochronous cycle too long" is also sometimes seen right after the
moment when a node was plugged into a bus or powered on.

The fact that you are getting these events in a loop could also be caused by a
loop of bus resets that look similar to the bus resets that accompany such bus
topology changes.

As you have noticed, one kind of bus reset loop in conjunction with some Sony
camcorders was fixed in kernel 2.6.35.  These were software-forced bus resets;
in that case forced by firewire-core in attempts to override a bus parameter
(gap count) that was irregularly set by the camcorder firmware.  The firmware
was fulfilling an optional Isochronous Resource Manager function that it must
not perform when a Bus Manager like firewire-core is present on the bus.  The
fix was to force the firewire-core node to take over Isochronous Resource
Manager role whenever it is detected that the present IRM does not comply with
IEEE 1394a-2000.

But the kind of bus resets that are followed by "isochronous cycle too long"
is more likely caused by hardware, not by software/firmware.  Defects on the
electrical level that cause too much noise on the bus are one common source of
such type of bus resets.  (Remember though, bus resets are by far not the only
cause for "isochronous cycle too long".)
-- 
Stefan Richter
-=====-==-=- =--= ===-=
http://arcgraph.de/sr/



