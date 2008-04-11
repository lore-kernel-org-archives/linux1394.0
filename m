Date: Fri, 11 Apr 2008 15:41:19 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: Re: agere fw323 + GOF repeaters regression
Message-ID: <20080411134119.GA27695@frolo.macqel>
References: <20080314235829.GA8338@frolo.macqel>
	<20080317184431.GA19110@frolo.macqel>
	<20080321144446.GA14710@frolo.macqel>
	<tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
	<20080327225455.GB28363@frolo.macqel>
	<20080410170425.GA12299@frolo.macqel>
	<47FE5110.2000901@s5r6.in-berlin.de>
	<20080410190809.GA20113@frolo.macqel>
	<tkrat.09dc30f97b321e60@s5r6.in-berlin.de>
	<20080410210902.GA20664@frolo.macqel>
MIME-Version: 1.0
In-Reply-To: <20080410210902.GA20664@frolo.macqel>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

On Thu, Apr 10, 2008 at 11:09:02PM +0200, Philippe De Muyter wrote:
> On Thu, Apr 10, 2008 at 09:28:40PM +0200, Stefan Richter wrote:
> > Philippe De Muyter wrote:
> > > On Thu, Apr 10, 2008 at 07:40:32PM +0200, Stefan Richter wrote:
> > >> We use a speed probe because there is no better way to determine the actual 
> > >> speed of 1394b PHYs.  If the speed probe tries a too high speed, the 
> > >> request will fail immediately with evt_no_ack or how it's called.
> > >>
> > >> However, since your 1394b connections are from the kernel's point of view 
> > >> behind the local node with S400, it should never try more than S400 anyway.
> > ...
> > > That does not seem to come from the speed test.  the culprit hpsb_read
> > > is called from nodemgr_do_irm_duties.
> > 
> > So I guess nodemgr_do_irm_duties is performed before
> > nodemgr_check_speed, isn't it?
> 
> nodemgr_do_irm_duties is performed in my log, but I do not see
> nodemgr_check_speed called.  I surmises it would have been called later
> if the driver was not blocked.
> 
> > 
> > Still, I wonder how it could try S800 to a node which is topologically
> > behind an S400 node (the local node, its neighbor the nearest S800
> > repeater, the neighbor's neighbor which is the next repeater, and so
> > on...).
> > 
> > I don't fully grasp the code in ieee1394_core.c::build_speed_map but I
> > expect it to pull down the remote node's initial speed to S400.  Does
> > it?
> 
> build_speed_map is well called before the problem, but I have not yet
> added debug printouts there.  I'll report as soon as I have something
> interesting.

I have added printouts to many functions working with link speed, and what
I get is :

[   11.452031] ohci1394: fw-host0: IntEvent: 00030010
[   11.452167] ohci1394: fw-host0: irq_handler: Bus reset requested
[   11.452301] ohci1394: fw-host0: Cancel request received
[   11.452438] ohci1394: fw-host0: Got RQPkt interrupt status=0x00008409
[   11.452574] ohci1394: fw-host0: SelfID interrupt received (phyid 1, not root)
[   11.452711] ohci1394: fw-host0: SelfID packet 0x807f8680 received
[   11.452845] ieee1394: Including SelfID 0x80867f80
[   11.452977] ohci1394: fw-host0: SelfID packet 0x817f8c96 received
[   11.453110] ieee1394: Including SelfID 0x968c7f81
[   11.453242] ohci1394: fw-host0: SelfID for this node is 0x817f8c96
[   11.453376] ohci1394: fw-host0: SelfID packet 0x823fc4d8 received
[   11.453509] ieee1394: Including SelfID 0xd8c43f82
[   11.453640] ohci1394: fw-host0: SelfID packet 0x833fc4dc received
[   11.453774] ieee1394: Including SelfID 0xdcc43f83
[   11.453905] ohci1394: fw-host0: SelfID complete
[   11.454041] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
[   11.454174] phdm : calling check_selfids
[   11.454305] phdm : check_selfids return 1
[   11.454435] phdm : check_selfids case
[   11.454566] phdm : build_speed_map
[   11.454696] phdm : setting speed[3] to S800 (selfid.speed)
[   11.454827] phdm : setting speed[2] to S800 (selfid.speed)
[   11.454958] phdm : setting speed[1] to S400 (selfid.speed)
[   11.455088] phdm : setting speed[0] to S400 (selfid.speed)
[   11.455219] phdm : fix speed[1] to S400 (min(speed[1], speed[2]))
[   11.455353] phdm : fix speed[2] to S800 (min(speed[2], speed[3]))
[   11.455487] phdm : fix speed[0] to S400 (min(speed[0], speed[3]))
[   11.455621] ieee1394: selfid_complete called with successful SelfID stage ... irm_id: 0xFFC1 node_id: 0xFFC1
[   11.455945] ieee1394: NodeMgr: Processing reset for host 0
[   11.456092] ohci1394: fw-host0: Single packet rcv'd
[   11.456224] ohci1394: fw-host0: Got phy packet ctx=0 ... discarded
[   11.600018] phdm nodemgr_do_irm_duties calling hpsb_read
[   11.600165] phdm : calling hpsb_send_packet_and_wait
[   11.600298] phdm :send_packet : sending packet too fast (at S800)
[   11.600432] ieee1394: send packet at S800: ffc30140 ffc1ffff f0000408
[   11.600770] ohci1394: fw-host0: Inserting packet for node 0-03:1023, tlabel=0, tcode=0x4, speed=3
[   11.601002] ohci1394: fw-host0: Starting transmit DMA ctx=0


After that, the driver is blocked.

Thus, in ieee1394_core.c::hpsb_selfid_complete, one calls check_selfids.
As check_selfids does not fail. one calls directly build_speed_map which
works on raw selfid information and keeps speed[2] at S800, as one sees
in my log above.

I have seen an interesting code segment that tries to limit the speed in
nodemgr:c::nodemgr_node_scan_one :

        /* Prepare for speed probe which occurs when reading the ROM */
        speed = &(host->speed[NODEID_TO_NODE(nodeid)]);
        if (*speed > host->csr.lnk_spd)
                *speed = host->csr.lnk_spd;
        ci->speed_unverified = *speed > IEEE1394_SPEED_100;

but nodemgr.c::nodemgr_node_scan_one is called by nodemgr.c::nodemgr_node_scan
which is called in nodemgr.c::nodemgr_host_thread after the call to
nodemgr.c::nodemgr_do_irm_duties :(

Should this snippet not be executed before build_speed_map ?

Philippe



