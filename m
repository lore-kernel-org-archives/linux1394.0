Message-ID: <475497DE.5040804@s5r6.in-berlin.de>
Date: Tue, 04 Dec 2007 00:57:18 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
	<47548A38.8080002@redhat.com>
In-Reply-To: <47548A38.8080002@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Stefan Richter wrote:
>> Dvgrab still stops capturing after 1 frame with my VIA VT6306(?) rev.46
>> based CardBus card in all tests, but I did only a few tests with that
>> card.

I've also got an onboard VT6306 and another one on a PCI card in an
uniprocessor PC.  I should update and test this dust catcher some day.

> I'm going to wager that whatever it is, its probably the same thing
> hitting me with my OHCI 1.0 VT6307 systems.

FWIW, this VT6306 CardBus card does not generate interrupts anymore
after the first one or two frames came in.  I should thumb through the
spec once more to get a better picture of the issue.  I hope it's not a
show-stopping erratum of the chips.
-- 
Stefan Richter
-=====-=-=== ==-- --=--
http://arcgraph.de/sr/



