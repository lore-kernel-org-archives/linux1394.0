Message-ID: <4698DB8C.2080807@s5r6.in-berlin.de>
Date: Sat, 14 Jul 2007 16:19:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Which controllers has Juju been tested with yet?
References: <11810860252987-git-send-email-krh@redhat.com>	<466A8A6E.2060007@s5r6.in-berlin.de>
	<59ad55d30706091341j607ff47aq54090b983088ee1@mail.gmail.com>
	<466B1FE6.6000905@s5r6.in-berlin.de>
In-Reply-To: <466B1FE6.6000905@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

I wrote on 2007-06-09:
> Kristian Høgsberg wrote:
>> Has the NEC card worked for you before with the new stack?
> 
> I'm not sure.  Could be that all the time I never did a test with
> fw-sbp2 over this card.  Attached is a typical log with the NEC card and
> a 1394b/OXFW912 and 1394a/StorageLynx disc, respectively.  This time I
> had the card in a newer SMP PC with PCI-to-CardBus adapter card, not in
> the old UP notebook.  Doesn't make a difference in the symptoms.
[...]
> Jun  9 23:00:59 stein end_request: I/O error, dev sdd, sector 0
> Jun  9 23:00:59 stein sd 7:0:0:0: [sdd] Result: hostbyte=DID_BUS_BUSY driverbyte=DRIVER_OK,SUGGEST_OK
[...]

I get the same with my new VIA VT6307 r46 based CardBus card, behind a
Ricoh RL5c475 PCI--CardBus bridge behind a PCIe--PCI bridge on a i945GM
system.  So perhaps it is not specific to the NEC controller but a
general problem with CardBus cards, or with PCI bridges.  The Sunix
1394b card with its TI XIO2000 PCIe--PCI bridge works fine though.  Both
CardBus cards, same disks and cables work perfectly when I switch to the
old drivers.

I'm going to try this again on my 266 MHz notebook with TI PCI1221
CardBus bridge eventually.  Alas I noticed today that this notebook has
a distro with defective gcc installed.  Hence I don't know when I be
able to do reliable tests on that machine, also on behalf of the crash
after APM suspend/resume...
-- 
Stefan Richter
-=====-=-=== -=== -===-
http://arcgraph.de/sr/



