Message-ID: <44F307BC.4080800@lewis.ch>
Date: Mon, 28 Aug 2006 17:11:56 +0200
From: "Michael W. Lewis" <michael@lewis.ch>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch>	<44DB6C97.5090602@s5r6.in-berlin.de>	<44E487CE.5080301@lewis.ch>	<44E4C2DB.6090505@s5r6.in-berlin.de>	<44E5BB39.1010008@lewis.ch>	<44E6F0C9.7070100@s5r6.in-berlin.de>
	<44E71974.8090407@lewis.ch> <44E72D48.3090606@s5r6.in-berlin.de>
In-Reply-To: <44E72D48.3090606@s5r6.in-berlin.de>
Reply-To: michael@lewis.ch
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

Hi Stefan (and the list),

How would I identify "electrical problems" on the bus if
there is no logging information which might lead one to
such a conclusion?

I have two discs (a Samsung and a Maxtor), each in their
own enclosure. I have a Genesys IDE/PCI host board.
Sometimes, I have them daisy chained, sometimes each in
its own "hole" in the Host board.

I have now run "all combinations" of cables, enclosures,
devices and power sequences.

- Is there any reason to believe that Maxtor disks (L200P0)
  present a particular problem when attached via Firewire
  enclosures???

- Has anyone any experience with using TWO Firewire devices
  at the same time? (To eliminate problems with critical
  section / resource locking problems.)

Kind regards, Mike
=======================================================
Stefan Richter wrote:
> Michael W. Lewis wrote:
>> 1. During all these problems, NO plug events should be
>>    happening as I am not plugging/unplugging any devices
>>    (other than those power up/down cycles which I forced
>>    to create some logging information).
>>
>> 2. The real problem is that device names and scsi hosts
>>    are changing during times when I am doing nothing (the
>>    system is also doing "nothing").
> 
> Then there are probably electrical problems on the bus. One of the 
> nodes, including the PC, or the cables may be defective or out of 
> specified tolerances. Or there may be something which induces EMI.
> 
> [...]
>> 7. The Firewire card shares interrupts with other devices.
>>    Could this be part of the problem? (Although I can't
>>    change it, the machine is an old DELL precision and
>>    doesn't give much freedom in the BIOS assignments.)
> 
> I don't know if this is possible; I am not familiar enough with the PC 
> architecture. Long ago, Linux had problems with IRQ routing, resulting 
> in ohci1394 not getting interrupts at all AFAIR. I never heard that the 
> reverse could happen, i.e. ohci1394 getting interrupts that belong to 
> other hardware. I don't know if this is possible at all.
> 
>> 8. Is there REALLY no way for me to trace bus events?
>>    (I am also prepared to build a kernel if it would
>>    help us).
> 
> What really happens on the bus can of course be only measured with a 
> signal analyzer. But the events that the drivers get from the OHCI chip 
> can be logged either by enabling "Excessive debugging output" in the 
> IEEE 1394 section of the kernel configuration (the title of this option 
> hints on its main advantage or disadvantage), or by changing the line
> 
> 	DBGMSG("IntEvent: %08x", event);
> 
> in linux/drivers/ieee1394/ohci1394.c::ohci_irq_handler() to
> 
> 	printk(KERN_INFO "ohci1394: IntEvent: %08x\n", event);
> 
> The meaning of the event bitfield can be obtained from OHCI 1.1 table 
> 6-1 on pages 62 to 64. A link to the OHCI specification can be found at 
> www.linux1394.org. After you changed the kernel option or modified the 
> source file, build the modules, install and reload them. If the running 
> kernel doesn't match the installed source tree, you may also need to 
> build and install the kernel image and reboot to the new kernel.
> 
> But it is questionable whether this brings more information beyond what 
> we know now. Whenever sbp2 logs that a reconnect succeeded or failed, it 
> means that there was a bus reset. If a bus reset happens even though 
> nothing was plugged in or out shortly before that (or was switched on or 
> off), then there is a hardware problem. On your hardware, there seem to 
> be even extraordinary bursts of resets (or extremely prolonged reset 
> phases which could only happen on defective hardware), making it 
> sometimes impossible for ieee1394 and sbp2 to reconnect.
> 
> (If sbp2 cannot reconnect or at least re-login in one go, the respective 
> SCSI device file will inevitably be shut down. A new one may be created 
> if sbp2 is being attached to the device again once the disturbance is over.)





