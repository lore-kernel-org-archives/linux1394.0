Date: Sun, 9 Jan 2011 17:34:37 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: General firewire questions
Message-ID: <20110109173437.3d67b1e2@stein>
In-Reply-To: <22B82470181E99469D89E85B3A603F341F9B1E@INSPIROSBS01.inspiro.local>
References: <22B82470181E99469D89E85B3A603F341F9B19@INSPIROSBS01.inspiro.local>
	<354001C13F414629A54266CBA0B68D96@inspiro.local>
	<22B82470181E99469D89E85B3A603F341F9B1E@INSPIROSBS01.inspiro.local>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ruud Beukema <Ruud.Beukema@inspiro.nl>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 04 Ruud Beukema wrote:
> Hi Stefan,
> 
> Thanks for the reply and best wishes for 2011 to you and all on the mailing list.
> 
> I've answered your questions and suggestions as well as I currently can below.
> I still have to do a little more testing, but I hope you'll be able to help me
> out already with this information.
> 
> Regards,
> Ruud
> 
> > Did you confirm with a bus analyzer or packet sniffer that there is no
> > response subaction on the bus?  (A PCILynx card + Linux' driver "nosy"
> > can be used as packet sniffer for such purposes.)
> 
> I've not yet sniffed the actual Firewire bus, but I did snif the Link <-> PHY
> interface with a logic analyzer (and I think the PHY, although having some
> intelligence, is quite transparent to the Firewire bus). So this is what happens
> when I send my async. read quadlet request:
> -- Arbitration of form NEXT_EVEN which is granted. The GRANT info reflects speed
>    S100 is to be used, while the requested and maximum allowed speed is S800. I
>    have no idea why...
> -- The FPGA then grabs the bus and transmits the Asynchronous Read for Quadlet
>    Data request
> -- Then 40 idle cycles (at +/- 100MHz, so that would be 40/8 = 5 cycles at S100
>    speed)
> -- Then (again with speed S100) an ACK_PENDING is returned by the camera.
> -- Then 16 idle cycles (at +/- 100MHz, so that would be 16/8 = 2 cycles at S100
>    speed)
> -- The FPGA then receives 0xFF during one cycle (at +/- 100MHz) (can this be the
>    camera grabbing the bus for a response?)
> -- Then 1 idle cycle again (at +/- 100MHz)
> -- Then a status update from the FPGA's PHY indicating an arbitration reset gap
>    ODD (while I would think we're in an EVEN interval after arbitrating for a
>    NEXT_EVEN)
> -- Then 1 idle cycle again (at +/- 100MHz)
> -- The FPGA then receives 0xFF during 4 cycles (at +/- 100MHz)
> -- Then 18 idle cycles follow (at +/- 100MHz)
> -- Then a status updarte from the FPGA's PHY again, this time indicating a
>    Subaction Gap
> 
> I would expect the arbitration reset gap and subaction gap to be present in
> reverse order though; first a subaction gap (after the ACK_PENDING) and then
> eventually an arbitration reset gap indicating the end of the fairness interval.

Haven't thought about it yet.


> > If so, maybe the camera's transaction layer is somehow tied to cycle
> > start reception and is unresponsive without that.  Or its firmware
> > expects configuration ROM read requests before control register
> > accesses.  In either case, the camera would not be quite spec compliant.
> 
> I shall investigate if sending cycle start packets makes any difference and get
> back to you on that. My current async-read-data-quadlet request is on address
> 0xFFFF F000 0000 (just for testing) which is supposed to be the STATE_CLEAR
> register according to the specs. I assume reading from this address is legal?

STATE_CLEAR is a required register and supports among else quadlet
reads.


> > Or you simply have a mistake in [ bus ID | phy ID | offset ] or other
> > fields of your read/write requests.  In that case, the camera should
> > send something else than ack_pending or it should send ack_pending plus
> > a response that indicates an error condition though, depending on what
> > went wrong.  But a firmware might get it wrong.
> 
> The destination ID of my read-request is 0xFFC0 (being the camera) and the
> offset is 0xFFFF F000 0000. The FPGA is at 0xFFC1. I have quadruple-checked
> the alignment/endianess being correct and the CRC being correct, but can't
> find anything odd here. And since an ACK_PENDING is returned I assume at
> least the CRC is correct and correctly sent, thus the other packet-quadlets,
> which have the same alignment as the CRC, may also assumed to be sent in the
> correct alignment.
> 
> > Also make sure that the self ID packet of the FPGA node is well-formed.
> 
> Sending the FPGA's Self-ID is taken care of by its PHY after requesting it
> to perform a bus reset and what I see on my analyzer is a camera Self-ID
> packet that also makes sense:
> 0x807FC694
> Physical ID: 000000
> L: 1, indicating Link On
> gap_cnt: 0x3F, which is the default
> sp: 11, indicating a speed other than S100, S200 and S400, which is
> correct since it is an S800 capable device
> brdg: 00, not bridge capable
> c: 0, no contender for the bus
> pwr: 110, powered from bus with 3W + 3W for link
> p0: 10, active and connected to parent node (which is the FPGA)
> p1: 01, not active
> p2: 01, not active
> i: 0, did not start current bus reset (which is correct, since the FPGA
> did this)
> m: 0, no more packets, the self-ID is a single quadlet long
> m: false

And the content of the local node's selfID is OK too?
-- 
Stefan Richter
-=====-==-== ---= -=--=
http://arcgraph.de/sr/



