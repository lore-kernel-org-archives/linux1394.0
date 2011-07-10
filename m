Date: Mon, 11 Jul 2011 01:02:02 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: kernel Panic with 1394 ohci driver
Message-ID: <20110711010202.32011719@stein>
In-Reply-To: <4E1A161D.1050304@ladisch.de>
References: <20110604002938.78c85881@stein> <20110604010625.1a37638e@stein>
	<4DEA697A.1090104@bourrigaud.info> <20110612145303.2099aa81@stein>
	<4DF4FF4F.4020607@bourrigaud.info> <20110612210111.3e979131@stein>
	<4DF528CF.50407@bourrigaud.info> <20110709235410.08004e5d@stein>
	<4E1A161D.1050304@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Joel bourrigaud <joel@bourrigaud.info>, =?UTF-8?B?QmrDuHJuIEZvcmJvcmQ=?= <bforbord@broadpark.no>, linux1394-devel@lists.sf.net

On Jul 10 Clemens Ladisch wrote:
> Stefan Richter wrote:
>  > firewire_ohci: Register access failure - please notify linux1394-devel=
@lists.sf.net
>  > firewire_ohci: DMA context ... has stopped, error code: ack_tardy
>=20
> That controller's datasheet says that ack_tardy is an extension that
> indicates that "a packet was received while the sytem power was off".

But why would that happen 47 seconds after bring-up while nothing is
attached?

Do you have a link to the datasheet?  At the moment I found two, one
extremely unfinished from April 1998 and one from October 2000,
http://www.fujitsu.com/downloads/MICRO/fma/pdf/mb86613l_um.pdf
(The L version is supposed to be identical to MB86613 except for the
package.)

> Section 7.4.4 says that the driver initialization must clear the PME
> enable bit and acknowledge any PME that happened before.  I'd guess this
> interrupt storm happens because the PME status is never cleared.
>=20
> Apparently, PME is enabled by default.  Stefan, Joel, Bj=C3=B8rn, please =
show
> the output of "lspci -vv" for this device.

0c:07.1 FireWire (IEEE 1394): Pinnacle Systems Inc. Device 0015 (prog-if 10=
 [OHCI])
        Subsystem: Pinnacle Systems Inc. Device 0023
        Control: I/O+ Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop- ParErr-=
 Stepping- SERR+ FastB2B- DisINTx-
        Status: Cap+ 66MHz- UDF- FastB2B+ ParErr- DEVSEL=3Dmedium >TAbort- =
<TAbort- <MAbort- >SERR- <PERR- INTx-
        Latency: 64 (8000ns min, 20000ns max), Cache Line Size: 64 bytes
        Interrupt: pin A routed to IRQ 10
        Region 0: Memory at fb7fe800 (32-bit, non-prefetchable) [size=3D2K]
        Capabilities: [44] Power Management version 2
                Flags: PMEClk- DSI- D1+ D2+ AuxCurrent=3D0mA PME(D0-,D1+,D2=
+,D3hot+,D3cold-)
                Status: D0 NoSoftRst- PME-Enable- DSel=3D0 DScale=3D0 PME-
        Kernel modules: firewire-ohci
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D=3D -=3D=3D=3D -=3D-=3D=3D
http://arcgraph.de/sr/

