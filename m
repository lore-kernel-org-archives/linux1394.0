Subject: Re: dvgrab stops working after some time.
From: q@nupi.com
In-Reply-To: <20030117042125.A21624@morpheus>
References: <1042632832.1611.17.camel@x30>
	 <1042769712.779.33.camel@kino.dennedy.org> <1042793958.1239.11.camel@x30>
	 <20030117042125.A21624@morpheus>
Message-Id: <1042795904.1242.19.camel@x30>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jan 17 01:33:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-01-17 at 10:21, Dan Maas wrote:
> Is the Ricoh controller OHCI compatible? Or something else?
it is OHCI compatible an works like a charm with raw1394.
but with dv1394 i was not able to cat /dev/ieee1394/dv/host0/PAL/in.


q


--- snip ---
lspci -vv -s 01:00.2
01:00.2 FireWire (IEEE 1394): Ricoh Co Ltd R5C552 IEEE 1394 Controller
(prog-if
10 [OHCI])
        Subsystem: IBM ThinkPad A/T/X Series
        Control: I/O- Mem+ BusMaster+ SpecCycle- MemWINV- VGASnoop-
ParErr- Stepping- SERR+ FastB2B-
        Status: Cap+ 66Mhz- UDF- FastB2B- ParErr- DEVSEL=medium >TAbort-
<TAbort- <MAbort- >SERR- <PERR-
        Latency: 64 (500ns min, 1000ns max)
        Interrupt: pin C routed to IRQ 11
        Region 0: Memory at d0201000 (32-bit, non-prefetchable)
[size=2K]
        Capabilities: [dc] Power Management version 2
                Flags: PMEClk- DSI- D1- D2- AuxCurrent=0mA
PME(D0+,D1-,D2-,D3hot+,D3cold+)
                Status: D0 PME-Enable- DSel=0 DScale=2 PME-





