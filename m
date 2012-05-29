Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: [PATCH 1/3 v2 RFC] firewire: ohci: handle register access failure
	in SClk domain
Date: Tue, 29 May 2012 16:47:10 +0800
Message-ID: <FC57104DF444434A9D1D8A7B4EBB292312E400BC@HC-EXCHANGE.nt-fsrvr.o2micro.com>
In-Reply-To: <4FC35227.5040002@ladisch.de>
References: <20120527171402.4085250a@stein>	<20120527171524.0592eb78@stein>	<4FC25F00.3040409@ladisch.de>
	<20120528020632.48b4db20@stein> <20120528093900.21d5cfc5@stein>
	<4FC35227.5040002@ladisch.de>
From: "Jennifer Li (TP)" <Jennifer.Li@o2micro.com>
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>, Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Ayan George <ayan.george@canonical.com>, linux1394-devel@lists.sourceforge.net, "Shirley Her (SC)" <shirley.her@o2micro.com>

Hi Clemens,

We don't have any PCI configuration registers which control PHY power
management, or PHY reset/initialization.

Best regards,
Jennifer
-----Original Message-----
From: Clemens Ladisch [mailto:clemens@ladisch.de]
Sent: Monday, May 28, 2012 6:24 PM
To: Stefan Richter
Cc: linux1394-devel@lists.sourceforge.net; Ayan George; Jennifer Li (TP)
Subject: Re: [PATCH 1/3 v2 RFC] firewire: ohci: handle register access
failure in SClk domain

Stefan Richter wrote:
> On May 28 Stefan Richter wrote:
>> Well, deferred Bus_Time initialization changes the picture somewhat
because
>> the O2Micro controller used to report regAccessFail only after Cycle
Timer
>> access, not after any of the other SClk domain accesses.

There is no direct requirement for any register to actually be
implemented in the SCLK domain; the only registers where this is
logically implied are the cycle timer and the PHY access register.

>> So yes, we could check for regAccessFail just once sometime late in
>> ohci_enable(), but we may need to add a dummy Cycle Timer access for
this
>> purpose.

BTW, the LPS bit is documented as reporting the value set by the driver,
not the actual SCLK status, so the loop in ohci_enable() is no guarantee
that setting LPS got the desired effect.  It might be worthwhile to
extend _this_ loop to check the cycle timer.

>> By the way, given that the Dells with O2Micro chip pretend to never
ever
>> get the SClk signal on if it wasn't already on by lucky accident:
Maybe
>> we should repeat writing 1 into HCControlSet.LPS.

Setting LPS when it's already set has no effect; we'd need to repeat the
software reset.  (Or maybe there should be a delay between the reset and
enabling LPS?)

> Or an even crazier idea:  In e.g. 5 or 10 seconds intervals, run
> ohci_enable() and read IsochronousCycleTimer and
IntEventSet.regAccessFail
> in it.  If the latter is on, shut the link down again with something
akin
> to pci_remove(), and go back into the loop.  If regAccessFail is off,
> proceed to let firewire-core use the link.
>
> The effect should be that the link is switched on and off again until
the
> user plugs another 1394 PHY in before an ohci_enable() happens.  Which
so
> far is the only known, reproducible way to get the PHY-link interface
> operational.

It appears that the PHY is still in some power management mode and does
not resume properly when the link sets LPS.  Maybe it's possible to kick
it by toggling some port enable bits.  (In theory, PHY accesses require
SCLK to begin with, but who knows how this integrated PHY is
implemented.)

Now, if the problem is that
1) the PHY doesn't come out of PM mode, and
2) we cannot access the PHY over the link-PHY interface,
then we cannot anything about this.

Jennifer, does this chip has any PCI configuration registers that
control PHY power management, or PHY reset/initialization ?


Regards,
Clemens



Unless otherwise stated, this e-mail message does not constitute a solicita=
tion to buy or sell any products or services, or to participate in any part=
icular trading strategy. This e-mail message and any attachments are intend=
ed solely for the use of the individual or entity to which it is addressed =
and may contain information that is confidential or legally privileged. If =
you are not the intended recipient, you are hereby notified that any dissem=
ination, distribution, copying or other use of this message or its attachme=
nts is strictly prohibited. If you have received this message in error, ple=
ase notify the sender immediately and permanently delete this message and a=
ny attachments. O2Micro International Ltd., and its subsidiaries and affili=
ates, are neither liable for the proper and complete transmission of the in=
formation contained in this communication, the accuracy of the information =
contained therein, nor for any delay in its receipt.





