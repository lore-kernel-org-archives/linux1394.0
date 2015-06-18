Date: Thu, 18 Jun 2015 18:50:48 +0200
From: Andreas Mohr <andim2@users.sourceforge.net>
Subject: Re: [RFC] ohci: ALi M5271 hotfix
Message-ID: <20150618165048.GA10079@rhlx01.hs-esslingen.de>
References: <20150617072535.GA30533@rhlx01.hs-esslingen.de>
	<20150618150936.0f8680b0@kant>
MIME-Version: 1.0
In-Reply-To: <20150618150936.0f8680b0@kant>
Reply-To: andi@lisas.de
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Andreas Mohr <andi@lisas.de>

On Thu, Jun 18, 2015 at 03:09:36PM +0200, Stefan Richter wrote:
> (adding Cc: linux1394-devel)

Yup, I shouldn't have kept it private
(such trouble cases with possibly informative results
should be discussed out in the open).

> On Jun 17 Andreas Mohr wrote:
> >  static const struct {
> >  	unsigned short vendor, device, revision, flags;
> >  } ohci_quirks[] = {
> > +	{PCI_VENDOR_ID_AL, PCI_DEVICE_ID_AL_M5271, PCI_ANY_ID,
> > +		/* QUIRK_CYCLE_TIMER | ? */ QUIRK_ROM_SKIP_BIBIMAGEVALID},
> >  	{PCI_VENDOR_ID_AL, PCI_ANY_ID, PCI_ANY_ID,
> >  		QUIRK_CYCLE_TIMER},
> 
> The cycle timer quirk is required for
>     ALi M5271, listed by lspci as M5253 [10b9:5253]
> according to commit 1c1517efe173 "firewire: ohci: enable cycle timer fix
> on ALi and NEC controllers" http://git.kernel.org/linus/1c1517efe173 .

Good review! ;)
Although I did verify this yesterday using test_cycle_time_v20100125.c,
and only with quirk enabled
did counter results end up properly atomic,
so yes, it's needed even with such "modern"(?) ALi types.

> Did you also already try something like
> 
>  	reg_write(ohci, OHCI1394_HCControlSet,
> -		  OHCI1394_HCControl_linkEnable |
>  		  OHCI1394_HCControl_BIBimageValid);
> +	flush_writes(ohci);  /* necessary? */
> +	reg_write(ohci, OHCI1394_HCControlSet,
> +		  OHCI1394_HCControl_linkEnable);
> 
> i.e. still set BIBimageValid, but do it separately from linkEnable?

Separately yes (especially since specs *seem* to "encourage"
possibly having it done separately *prior* to setting linkEnable),
but not with posted-write flushing.

> Does your ALi card advertise itself as OHCI 1.0 or OHCI 1.1 compliant?
> I need to check my own card.

lspci -n -vvxxx:

00:0b.4 0c00: 10b9:5253 (prog-if 10 [OHCI])
        Subsystem: 10b9:5253
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Step
        Status: Cap+ 66MHz+ UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort
        Latency: 32 (750ns max), Cache Line Size: 32 bytes
        Interrupt: pin C routed to IRQ 17
        Region 0: Memory at db003000 (32-bit, non-prefetchable) [size=2K]
        [virtual] Expansion ROM at 20000000 [disabled] [size=64K]
        Capabilities: [80] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0-,D1+,D2+,D3hot
                Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME+
        Kernel driver in use: firewire_ohci
00: b9 10 53 52 06 00 b0 02 00 10 00 0c 08 20 80 00
10: 00 30 00 db 00 00 00 00 00 00 00 00 00 00 00 00
20: 00 00 00 00 00 00 00 00 00 00 00 00 b9 10 53 52
30: 00 00 00 00 80 00 00 00 00 00 00 00 07 03 00 03
40: 00 00 00 00 50 48 80 80 80 0a 00 10 00 00 00 00
50: d4 01 64 20 00 0f 29 00 00 00 00 00 81 00 00 08
60: 00 00 00 00 00 30 00 1f 00 00 1f 55 00 00 00 00
70: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
80: 01 00 02 76 00 80 00 00 00 00 00 00 00 00 00 00
90: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
a0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
b0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
c0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
d0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
e0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00
f0: 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00 00

lspci:

00:0b.4 FireWire (IEEE 1394): ULi Electronics Inc. M5253 P1394 OHCI 1.1 Controller (prog-if 10 [OHCI
        Subsystem: ULi Electronics Inc. M5253 P1394 OHCI 1.1 Controller
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr- Stepping- SERR- FastB2B-
        Status: Cap+ 66MHz+ UDF- FastB2B+ ParErr- DEVSEL=medium >TAbort- <TAbort- <MAbort- >SERR- <P
        Latency: 32 (750ns max), Cache Line Size: 32 bytes
        Interrupt: pin C routed to IRQ 17
        Region 0: Memory at db003000 (32-bit, non-prefetchable) [size=2K]
        [virtual] Expansion ROM at 20000000 [disabled] [size=64K]
        Capabilities: [80] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=0mA PME(D0-,D1+,D2+,D3hot+,D3cold-)
                Status: D0 NoSoftRst- PME-Enable- DSel=0 DScale=0 PME+
        Kernel driver in use: firewire_ohci

> Notes:
>   - OHCI 1.2-draft and 1.1 say "Software may only set [BIBimageValid]
>     when HCControl.linkEnable is zero."  OHCI 1.0 does not define
>     BIBimageValid, i.e. it is an 1.1 novum.

Aw crap, I haven't seen the >= 1.1 BIBimageValid fact yet.
That is an entirely new perspective,
since it would quite likely mean that we should change this "quirk"
into an actual driver "feature"
for not setting BIBimageValid (or even config ROM handling as a whole?)
for hardware < 1.1 (or hardware which advertises 1.1 but is broken).

(i.e., have cleanly isolated driver "feature" implementation
to *enable* config ROM handling processing, with BIBimageValid etc.)

>   - I understand from your bugzilla post that you tried this together with
>     SBP-2 I/O.  Targets access an initiator's BIB by quadlet read requests
>     according to SBP-2 clause 8.2 and 8.3, thus are not relying on block
>     read requests which would be facilitated by OHCI 1.1/1.2-draft 5.5.6.

Darn, I'll have to read up much more on specs
in order to even begin to understand what you are saying ;)
(since the card failed to work,
I did not focus on SBP-2 at all,
I then merely of course wanted to see my HDD operative
once the card *did* [start to] work)

Thank you for the detailed comments!

I'm currently unsure
on whether I'll continue submission
of this hotfix-style BIBimageValid "quirk" -
instead, it should probably already be reworked
into a config ROM feature to be disabled for < 1.1.

However, since my card "is"(?) 1.1,
it is expected to have BIBimageValid support,
this I will now focus on checking config ROM differences / weirdness
since I already suspect that this could be broken in my case
(rcv size?? BTW ieee1394 did apply some tweaking there...).

Andreas Mohr



