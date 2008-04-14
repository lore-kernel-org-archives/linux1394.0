Date: Mon, 14 Apr 2008 17:38:13 +0200
From: Philippe De Muyter <phdm@localhost>
Subject: Re: [PATCH] ieee1394 : limit early node speed to host interface speed
Message-ID: <20080414153813.GA8148@frolo.macqel>
References: <tkrat.4799e8f0658b612c@s5r6.in-berlin.de>
	<20080327225455.GB28363@frolo.macqel>
	<20080410170425.GA12299@frolo.macqel>
	<47FE5110.2000901@s5r6.in-berlin.de>
	<20080410190809.GA20113@frolo.macqel>
	<tkrat.09dc30f97b321e60@s5r6.in-berlin.de>
	<20080410210902.GA20664@frolo.macqel>
	<20080411134119.GA27695@frolo.macqel>
	<20080411142759.GA30293@frolo.macqel>
	<4801D4FE.5030204@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <4801D4FE.5030204@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddouxcha@is.naist.jp>

Hi Stephan,

On Sun, Apr 13, 2008 at 11:40:14AM +0200, Stefan Richter wrote:
> Some feedback before I go offline for a few days:
>
> Philippe De Muyter wrote:
>> On Fri, Apr 11, 2008 at 03:41:19PM +0200, Philippe De Muyter wrote:
>>> I have seen an interesting code segment that tries to limit the speed in
>>> nodemgr:c::nodemgr_node_scan_one :
>>>
>>>         /* Prepare for speed probe which occurs when reading the ROM */
>>>         speed = &(host->speed[NODEID_TO_NODE(nodeid)]);
>>>         if (*speed > host->csr.lnk_spd)
>>>                 *speed = host->csr.lnk_spd;
>>>         ci->speed_unverified = *speed > IEEE1394_SPEED_100;
>>>
>>> but nodemgr.c::nodemgr_node_scan_one is called by 
>>> nodemgr.c::nodemgr_node_scan
>>> which is called in nodemgr.c::nodemgr_host_thread after the call to
>>> nodemgr.c::nodemgr_do_irm_duties :(
>>>
>>> Should this snippet not be executed before build_speed_map ?
>
> Interesting.  I didn't remember that I actually added this limiting of the 
> per-topology speed to host->csr.lnk_spd when I did the speed probe code.
>
> Right now I would say:  The code in ieee1394_core which builds the speed 
> map from the self ID information should automatically take care that the 
> speed between local node and a remote node does not exceed the PHY speed of 
> any 1394a node in the whole path from local node to this remote node, 
> including local node and remote node.  I don't know though if ieee1394_core 
> does this correctly.

No, it does not (except with my proposed patch), and I have difficulties
understanding the logic here.  Furthermore, the node numbers there do
not match the ones given by gscanbus.  In my testcase, gscanbus gives
3 for the host controller, 2 and 1 for the gof repeaters and 0 for the
iidc camera, while the kernel log below shows that S800 nodes have index
2 and 3.

>
> The speed limiter in the speed probe preparation which you quoted should 
> only be necessary if the local node's link speed is slower than the local 
> node's PHY speed.  An extremely unlikely case, because virtually all OHCI 
> cards come with link speed >= PHY speed.  (In fact, I wrote in the 
> changelog for this speed limiter that I wanted to fix the specific case of 
> the local node having a 1394b PHY and IEEE1394_SPEED_MAX being bigger than 
> the local PHY speed.)
>
> (The rest of nodemgr's speed probe then has to take care of
>   - the as yet entirely unknown speed of any 1394b cable hops,
>   - the as yet unknown link speed of each remote node, which may be
>     less than the remote node's PHY speed.  There are cameras which
>     are built that way.)
>
> Now to your question:  Yes, limiting all speed values to the local node's 
> link speed should rather be done in build_speed_map.  I probably missed 
> that because host->csr is somewhat highlevel.  I have to check if it is 
> always available when build_speed_map is run.

host->csr.lnk_spd is set in __devinit ohci1394_pci_probe after a call
to ohci_initialize, so I think it should be safe to use it everywhere.

>
> Anyway, this limiting should, as I said, only be necessary if the local 
> link speed is less than the local PHY speed.
>
> But there is one other thing which I missed or ignored when I implemented 
> the speed probe:  All accesses to remote nodes which are performed in the 
> IRM code should be done at S100, because at that time the speed of any 
> 1394b cable hops and all link speeds are still unknown.

That will be more difficult, because nodemgr.c::nodemgr_do_irm_duties
uses ieee1394_transactions.c::hpsb_read, a generic function function
which has no speed parameter.

>
>> The following patch limits the node speed to the host interface speed,
>> before using it.
>> Signed-off-by: Philippe De Muyter <phdm@localhost>
>> --- a/drivers/ieee1394/ieee1394_core.c	2008-01-24 23:58:37.000000000 +0100
>> +++ b/drivers/ieee1394/ieee1394_core.c	2008-04-11 15:08:09.000000000 +0200
>> @@ -372,7 +374,9 @@
>>  			if (sid->port1 == SELFID_PORT_CHILD) cldcnt[n]++;
>>  			if (sid->port2 == SELFID_PORT_CHILD) cldcnt[n]++;
>>   			speedcap[n] = sid->speed;
>> +			if (speedcap[n] > host->csr.lnk_spd)
>> +				speedcap[n] = host->csr.lnk_spd;
>>  			n--;
>>  		}
>>  	}
>
> (Is host->csr under all circumstances available here?  And 
> host->csr.lnk_spd valid?  I will check this when I'm back from travel...)

As I wrote above, yes, it is set in __devinit ohci1394_pci_probe.

>
> It should suffice to set this only once for the local node.  Then the rest 
> of the speed calculations should in theory take this speed limit into 
> account, since the speed between any remote node and the local node 
> necessarily must not exceed the local node's speed.
>
> Now to your previous post:
>
>>> [   11.452574] ohci1394: fw-host0: SelfID interrupt received (phyid 1, 
>>> not root)
>>> [   11.452711] ohci1394: fw-host0: SelfID packet 0x807f8680 received
>>> [   11.452845] ieee1394: Including SelfID 0x80867f80
>>> [   11.452977] ohci1394: fw-host0: SelfID packet 0x817f8c96 received
>>> [   11.453110] ieee1394: Including SelfID 0x968c7f81
>>> [   11.453242] ohci1394: fw-host0: SelfID for this node is 0x817f8c96
>>> [   11.453376] ohci1394: fw-host0: SelfID packet 0x823fc4d8 received
>>> [   11.453509] ieee1394: Including SelfID 0xd8c43f82
>>> [   11.453640] ohci1394: fw-host0: SelfID packet 0x833fc4dc received
>>> [   11.453774] ieee1394: Including SelfID 0xdcc43f83
>>> [   11.453905] ohci1394: fw-host0: SelfID complete
>>> [   11.454041] ohci1394: fw-host0: PhyReqFilter=ffffffffffffffff
>>> [   11.454174] phdm : calling check_selfids
>>> [   11.454305] phdm : check_selfids return 1
>>> [   11.454435] phdm : check_selfids case
>>> [   11.454566] phdm : build_speed_map
>>> [   11.454696] phdm : setting speed[3] to S800 (selfid.speed)
>>> [   11.454827] phdm : setting speed[2] to S800 (selfid.speed)
>>> [   11.454958] phdm : setting speed[1] to S400 (selfid.speed)
>>> [   11.455088] phdm : setting speed[0] to S400 (selfid.speed)
>>> [   11.455219] phdm : fix speed[1] to S400 (min(speed[1], speed[2]))
>>> [   11.455353] phdm : fix speed[2] to S800 (min(speed[2], speed[3]))
>>> [   11.455487] phdm : fix speed[0] to S400 (min(speed[0], speed[3]))
>>> [   11.455621] ieee1394: selfid_complete called with successful SelfID 
>>> stage ... irm_id: 0xFFC1 node_id: 0xFFC1
>
> OK.  So the local node is an FW323 which is an 1394 S400 integrated link 
> and PHY.  This means ieee1394_core should compute speeds of S400 or less 
> for all nodes (for the speed between local node and remote node), without 
> having to look at host->csr.lnk_spd.
>
> Let's dissect the local node's self ID packet, 817f8c96:
> phy_id = 1
> L = link active = on
> gap_cnt = 63
> sp = PHY speed = S400
> c = contender = yes
> pwr = power class = 4 "node may be powered from the bus and is using up to 
> 3W and no additional bus power is needed to enable the link" which is most 
> certainly bogus --- but many devices set this wrong
> p0 = PHY port 0 = connected to parent port
> p1 = PHY port 1 = not connected
> p2 = PHY port 2 = not connected
>
> As expected, the FW323's PHY speed is fine.  If ieee1394_core worked 
> correctly, it would wouldn't ever leave any host->speed[*] larger than 
> S400.  I suspect there is missing something in this loop:
>
> 	/* fix up direct children count to total children count;
> 	 * also fix up speedcaps for sibling and parent communication */
> 	for (i = 1; i < nodecount; i++) {
> 		for (j = cldcnt[i], n = i - 1; j > 0; j--) {
> 			cldcnt[i] += cldcnt[n];
> 			speedcap[n] = min(speedcap[n], speedcap[i]);
> 			n -= cldcnt[n] + 1;
> 		}
> 	}

I agree with you, there must be something wrong there.  If only I knew
which index is the host controller, and which indices are nodes serially
or parallel connected.

Philippe



