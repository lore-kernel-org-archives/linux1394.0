Message-ID: <4B81178D.1020501@s5r6.in-berlin.de>
Date: Sun, 21 Feb 2010 12:22:53 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <20100214230427.1d549380@ninja>
In-Reply-To: <20100214230427.1d549380@ninja>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Matthias B." <msbREMOVE-THIS@winterdrache.de>
Cc: linux1394-devel@lists.sourceforge.net

Matthias B. wrote on  2010-02-14:
> Hi,
> 
> my kernel just said this to me:
> 
> firewire_ohci: Register access failure - please notify
> linux1394-devel@lists.sf.net firewire_ohci: PCI posted write error
> firewire_ohci: PCI posted write error
> firewire_ohci: PCI posted write error
> firewire_ohci: PCI posted write error
> 
> 
> and about 2 minutes later it locked up completely. I've been having
> problems with random lockups for some time now and am looking for the
> culprit. However, this is the first time the above message has appeared
> in my kernel log. The other lockups were never accompanied by any kind
> of error message. What does the above message mean? And more
> importantly, why is firewire_ohci doing anything in the first place,
> when I've never attached a Firewire device in my life?

First of all, an explanation what these events are supposed to mean:


1.)  The "Register access failure" event is an interrupt which the
FireWire link layer controller generates when an access to one of the
memory-mapped registers (MMIO) failed due to a special condition.

A clock signal from the physical FireWire bus interface chip is missing
(SCLK).  The link layer won't generate a PCI bus error then, only
generate that interrupt.  If an MMIO read failed this way, undefined
values were read, and if an MMIO write failed this way, it had no write
effect.

This may mean that firewire-ohci did not enable a state flag (LPS, link
power status) correctly, but I think this is unlikely since there is a
test whether the flag went on (drivers/firewire/ohci.c::ohci_enable()).

It could also mean that this controller exhibits a behaviour that is
described in OHCI 1394 1.1 section 4:

    "In the normal operation of some systems, the SCLK clock signal
    from the PHY might not be active at all times when HCControl.LPS
    is set to 1.  Software shall verify accesses to the Open HCI
    registers listed above against IntEvent.regAccessFail to
    guarantee successful completion."

Among those registers that are "listed above" in that clause of the OHCI
spec, there are some which are accessed by firewire-ohci in the later
phase of the driver startup.

In all, there are 23 registers that are prone to this condition
according to the spec.  However, neither the older ohci1394 driver which
has been in use on many controllers for many years nor its newer
replacement firewire-ohci check for regAccessFail immediately after
accessing one of these 23 registers.  If there really are controllers
out there which need this check, then it went unnoticed until now.  Alas
ohci1394 did never contain the "Register access failure" log message
which was only added to firewire-ohci fairly recently.
IntEvent.regAccessFail is an event which was added in OHCI 1394 v1.1
2000-01-06, i.e. it is not present in OHCI 1394 v1.0 1997-10-20.

The executive summary is that "Register access failure" is (seemingly) a
problem with MMIO in conjunction with link <--> PHY interface state.
However, the other errors that you got let me suspect that this is not
really what happened.


2.)  The "PCI posted write error" is an event which happens when an
incoming write request was already accepted and acknowledged by the link
layer controller but could then not be written to main memory due to a
PCI bus error.  This may happen within two types of DMA (physical
response unit and AR-Req response unit for write requests within a
special IEEE 1394 address region).

While there is once certain type of DMA going on right after a FireWire
controller was enabled by the driver even if you never plug anything
into the FireWire port (reception of the local node's
self-identification packet after the initial FireWire bus reset), there
is definitely none of the DMAs going to happen that could cause a "PCI
posted write error", let alone four of them in a row, if there is
nothing plugged into the bus.  Even if there was a hub or repeater
present (such as in some more expensive front panels with FireWire
ports, notably Apple Mac Pro), these hubs won't initiate the kind of
requests that are subject to posted PCI writes.


So, therefore I suspect that these events are bogus and something else
actually happens.

Matthias, how does "lspci -nnv" list your FireWire controller?   Are
there other PCI devices (and drivers) which are on the same IRQ as the
FireWire controller according to lspci and to /proc/interrupts?

If you make sure that firewire-ohci and ohci1394 are never loaded (i.e.
are not statically built into the kernel image and are blacklisted in
/etc/modprobe.conf or even deleted from
/lib/modules/2.6.*/kernel/drivers/{firewire,ieee1394}/), would this make
your system run stable?
-- 
Stefan Richter
-=====-==-=- --=- =-=-=
http://arcgraph.de/sr/



