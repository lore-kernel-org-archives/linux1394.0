Message-ID: <4E1A1825.2050804@bourrigaud.info>
Date: Sun, 10 Jul 2011 23:22:45 +0200
From: Joel bourrigaud <joel@bourrigaud.info>
MIME-Version: 1.0
Subject: Re: kernel Panic with 1394 ohci driver
References: <20110604002938.78c85881@stein>
	<20110604010625.1a37638e@stein>	<4DEA697A.1090104@bourrigaud.info>
	<20110612145303.2099aa81@stein>	<4DF4FF4F.4020607@bourrigaud.info>
	<20110612210111.3e979131@stein>	<4DF528CF.50407@bourrigaud.info>
	<20110709235410.08004e5d@stein> <4E1A161D.1050304@ladisch.de>
In-Reply-To: <4E1A161D.1050304@ladisch.de>
Content-Type: text/plain; charset="UTF-8"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: =?UTF-8?B?cmQ=?= <bforbord@broadpark.no>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sf.net

this is the answer to the command you gave to us

05:03.1 FireWire (IEEE 1394): Pinnacle Systems Inc. Device 0015 (prog-if=20
10 [OHCI])
     Subsystem: Pinnacle Systems Inc. Device 0023
     Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=20
Stepping- SERR- FastB2B- DisINTx-
     Status: Cap+ 66MHz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort-=20
<TAbort- <MAbort- >SERR- <PERR- INTx-
     Latency: 32 (8000ns min, 20000ns max), Cache Line Size: 64 bytes
     Interrupt: pin A routed to IRQ 18
     Region 0: Memory at fbcfe000 (32-bit, non-prefetchable) [size=3D2K]
     Capabilities: <access denied>
     Kernel driver in use: firewire_ohci

Hope it is helpful.
Cheers,

Joel



Le 10/07/2011 23:14, Clemens Ladisch a =C3=A9crit :
> Stefan Richter wrote:
> > I now got a Pinnacle MovieBoard 12 myself.  When I load=20
> firewire-ohci and
> > connect a device, a storm of interrupt messages floods the kernel=20
> log and
> > the machine becomes unresponsive.  The messages mostly contain of
> > repetitions of the following:
> >
> > firewire_ohci: Register access failure - please notify=20
> linux1394-devel@lists.sf.net
> > firewire_ohci: DMA context ... has stopped, error code: ack_tardy
>
> That controller's datasheet says that ack_tardy is an extension that
> indicates that "a packet was received while the sytem power was off".
>
> Section 7.4.4 says that the driver initialization must clear the PME
> enable bit and acknowledge any PME that happened before.  I'd guess this
> interrupt storm happens because the PME status is never cleared.
>
> Apparently, PME is enabled by default.  Stefan, Joel, Bj=C3=B8rn, please =
show
> the output of "lspci -vv" for this device.
>
> > I will submit a preliminary patch which simply prevents
> > firewire-ohci from attaching itself to Pinnacle cards.
>
> Please check for the original PCI ID too (10cf:200c).
>
>
> Regards,
> Clemens



