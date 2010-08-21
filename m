Message-ID: <4C6FFC29.5030104@s5r6.in-berlin.de>
Date: Sat, 21 Aug 2010 18:17:45 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bug 16577] Firewire drive throughput slow, hangs,
	sbp2_scsi_aborts
References: <bug-16577-4803@https.bugzilla.kernel.org/>
	<201008131322.o7DDMh5W024181@demeter.kernel.org>
In-Reply-To: <201008131322.o7DDMh5W024181@demeter.kernel.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

(Cc: linux1394-devel@lists.sourceforge.net)

bugzilla-daemon@bugzilla.kernel.org wrote:
> https://bugzilla.kernel.org/show_bug.cgi?id=16577
> 
> --- Comment #7 from bt@lawngnome.org  2010-08-13 13:22:43 ---
> You are correct, at 8950 + timestamps I had yanked out the card because
> everything had hung.
> 
> I've verified that the disk firmware is up to date on previous occasions
> (within 6mos).  I will do so again in case anything has changed recently.
> 
> I've contacted LaCie to see if they can clarify what revision the phys layer
> chipset is.  Is it correct for one to guess that OS X has workarounds to deal
> with the potentially buggy LaCie drive firmware?   OS X is the obvious usual
> target market for this gear.

There have been occasional complaints from OS X users over trouble with LaCie
drives.  But maybe the disk is perfectly fine and it is rather an issue with
the TSB82AA2 card.

I have the following TSB82AA2 + TSB81BA3 based cards myself:
  - An AVLAB PCI card.  Worked mostly OK for a while, except with a 1394b 2.5"
disk enclosure from AVLAB themselves (go figure), eventually became unusable
with any other 1394b disks.
  - A Sunix PCIe card.  Worked quite well for quite a long time.  I had to
force the bus into 1394a arbitration mode though (by plugging in an additional
1394a node) whenever I used it together with a TSB81BA3 based 8-port 1394b
repeater.  I blamed it on the repeater.  Not long ago the card became unusable
for any of the 1394b devices that I have here.  I could continue to use it
with 1394a devices.  Recently, those stopped to work properly on this card
too, so I replaced that card now too.  I discovered that the mentioned 8-port
hub works without the 1394a trick on an Agere 1394b card.
  - An IOI CardBus card, FWB-CB01; version of the PHY within unknown but IOI's
web site says TSB81BA3.  Worked a while with 1394b devices, but stopped
working for 1394b not too long after purchase and only light usage.
  - A LaCie CardBus card, PN 109945.  Note how the plastic part of it looks
just like IOI FWB-CB01, only the metal part differs.  Right on arrival, this
card malfunctioned with any 1394b device like the IOI card is doing.

This is the complete list of all TSB82AA2 + TSB81BA3 cards ever in my
possession.  :-)  The typical behavior with all of these cards presently is
that there many bus resets when 1394b devices are connected.  However, given
that at least some of these cards worked better before for a longer or shorter
period, maybe your card is in an early stage of degradation only.  (Your
attachment 27424 does not show those bus reset loops.)

> I was unable to find a "Debugging firewire issues" HOWTO.  Is there some knob I
> can tweak, or some place I can RTFM, to get more debugging output from the
> kernel that may be useful?

There is the debug parameter of firewire-ohci that you already found. However,
it is unlikely to reveal anything useful in this case as far as I can tell.
Note that 99.9% of the traffic from/to FireWire storage devices goes on
without interrupts, hence is not logged by firewire-ohci's debug feature.

Firmware issues on the level of SCSI command set support can be investigated
with command logging of the SCSI core.  You need the right compile options
enabled in the kernel config, and you need to feed some obscure numbers into a
sysfs interface.  Here is an example which I wrote down a while ago when I
needed it:
# echo 9216 > /sys/module/scsi_mod/parameters/scsi_logging_level

If the troubles always happen after some special requests that are not
normally seen during normal usage, e.g. after inquiry (in contrast to read or
write), then it probably is a firmware issue.

> Thanks for your diagnosing and comments thus far.
> 

----------------

> --- Comment #8 from bt@lawngnome.org  2010-08-15 03:41:44 ---
> Created an attachment (id=27447)
>  --> (https://bugzilla.kernel.org/attachment.cgi?id=27447)
> dmesg with ohci parameter debug=255
> 
> While copying files to firewire drives with ohci debug=255, many
> pending/canceled transactions.  Are these important?

----------------

> [ 8391.837568] firewire_ohci: IRQ 00000021 AR_resp AT_req
> [ 8391.837579] firewire_ohci: AR spd 3 tl 19, ffc1 -> ffc2, ack_complete, W resp
> [ 8391.837585] firewire_ohci: AT spd 3 tl 19, ffc2 -> ffc1, pending/cancelled, BW req, fffff0100008 8,0
> [ 8391.842839] firewire_ohci: IRQ 00000010 AR_req
> [ 8391.842852] firewire_ohci: AR spd 3 tl 0e, ffc1 -> ffc2, ack_complete, BW req, 000100000000 8,0
> [ 8391.843021] firewire_ohci: IRQ 00000021 AR_resp AT_req
> [ 8391.843031] firewire_ohci: AR spd 3 tl 1a, ffc1 -> ffc2, ack_complete, W resp
> [ 8391.843038] firewire_ohci: AT spd 3 tl 1a, ffc2 -> ffc1, pending/cancelled, BW req, fffff0100008 8,0
> [ 8391.848305] firewire_ohci: IRQ 00000010 AR_req
> [ 8391.848318] firewire_ohci: AR spd 3 tl 12, ffc1 -> ffc2, ack_complete, BW req, 000100000000 8,0
> [ 8391.848518] firewire_ohci: IRQ 00000021 AR_resp AT_req
> [ 8391.848529] firewire_ohci: AR spd 3 tl 1b, ffc1 -> ffc2, ack_complete, W resp
> [ 8391.848535] firewire_ohci: AT spd 3 tl 1b, ffc2 -> ffc1, pending/cancelled, BW req, fffff0100008 8,0
> [ 8391.853768] firewire_ohci: IRQ 00000010 AR_req

This is perfectly normal traffic during use of a FireWire storage device.

"AR spd 3 tl 0e, ffc1 -> ffc2, ack_complete, BW req, 000100000000 8,0"

A write request was received.   The transaction was completed with "ACK complete".

"AR spd 3 tl 19, ffc1 -> ffc2, ack_complete, W resp"
"AT spd 3 tl 19, ffc2 -> ffc1, pending/cancelled, BW req, fffff0100008 8,0"

A write request was sent, an "ACK pending" received; then a write response was
received and the controller answered that with an"AC complete".  As a twist,
the controller first sent an interrupt event about the received response (the
AR interrupt) before it sent the interrupt about the sent request (the AT
interrupt).  This is why the log says a seemingly indecisive
"pending/cancelled" in the AT event rather than "ack_pending" as it would if
the more logical order of AT-req interrupt -> AR-resp interrupt had happened.
However, it is quite common that controllers reorder those interrupt events.

> --- Comment #9 from bt@lawngnome.org  2010-08-15 03:45:33 ---
> To try separating the drives from the card, I setup an IP over firewire network
> between a Mac OS X laptop and my LaCie card w/ firewire_net.  The network
> activity of copying files etc stuttered/hung, waited, restarted, etc similarly
> to the way disk activity does.

firewire-net is not quite stable yet.  So this doesn't say much about the card
or the disk.

Does the disk work well under OS X?

Another thing that you could test is to put the OS X laptop (if it is an Apple
laptop, not a Hackintosh) into target disk mode (press and hold the "t" key
while you power the laptop up), the put Linux laptop -- Apple laptop --
FireWire disk into a chain and try to use the latter.  I.e. let the Apple
laptop act as an expensive FireWire repeater.  Perhaps this also works if you
plug this chain together and then power the Apple laptop up normally or have
it hibernating or whatever.
-- 
Stefan Richter
-=====-==-=- =--- =-=-=
http://arcgraph.de/sr/



