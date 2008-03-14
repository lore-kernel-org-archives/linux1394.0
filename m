Date: Sat, 15 Mar 2008 00:58:29 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: optic fiber repeaters support status
Message-ID: <20080314235829.GA8338@frolo.macqel>
References: <47D460BB.8050705@php-site.de>
	<20080309221944.GA3863@netgate.macqel>
	<47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <47D64DB4.4020808@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Damien Douxchamps <ddouxcha@is.naist.jp>

Hi Stephan,

On Tue, Mar 11, 2008 at 10:15:32AM +0100, Stefan Richter wrote:
> I wrote:
>> Philippe De Muyter wrote:
>>> It seems like the culprit is the FW323 chip.
>>> Summary : the FW323/GOF repeater 800 combination is not supported anymore
>>> at the moment (2.6.22) in linux.  IIRC it used to work with linux 2.4.21.
>> FWIW, I chained up
>>   - Intel Mac mini; lspci: "Agere Systems FW323 (rev 61)",
>>   - Unibrain 1394b repeater (3 cable ports),
>>   - MacPower IceCube 800+ HDD,
>>   - Unibrain Fire-i
>> and did a short test with 2.6.25-rc4 and the "old" stack (only whether I/O 
>> to the disk works and whether the Fire-i is recognized by the ieee1394 
>> driver's nodemgr) and the new stack (camera control and reception).  
>> Works.
>
> PS:  The Set/Get PHY reg timeouts don't happen here.  I shall try something 
> later today.

I compiled 2.6.25-rc5 with a nearly allyesconfig on the same box and
tested with gscanbus and the old stack.  gscanbus saw the the camera
behind the two repeaters and the 80 m GOF, but coriander did not start.
There was nothing to find in `dmesg' because of the noise made by the fact
that all the debugging were active.

I suppressed some debugging info in the kernel .config and recompiled.
Now gscanbus does not start anymore.  gscanbus blocks and dmesg says :

    [  258.283193] raw1394:read_request called
    [  258.283202] ieee1394: send packet local: ffc10140 ffc1ffff f0000200
    [  258.283207] ieee1394: received packet: ffc10140 ffc1ffff f0000200
    [  258.283215] ieee1394: send packet local: ffc10160 ffc10000 00000000 4f861cbb
    [  258.283219] ieee1394: received packet: ffc10160 ffc10000 00000000 4f861cbb
    [  258.312291] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
    [  258.312297] ieee1394: send packet at S100: 01800000 fe7fffff
    [  258.312305] ohci1394: fw-host0: Inserting packet for node 0-00:0000, tlabel=0, tcode=0x0, speed=0
    [  259.362489] raw1394:read_request called
    [  259.362496] ieee1394: send packet local: ffc10540 ffc1ffff f0001000
    [  259.362501] ieee1394: received packet: ffc10540 ffc1ffff f0001000
    [  259.362507] ieee1394: send packet local: ffc10560 ffc10000 00000000 1be60600
    [  259.362511] ieee1394: received packet: ffc10560 ffc10000 00000000 1be60600
    [  259.362753] raw1394:read_request called
    [  259.362758] ieee1394: send packet local: ffc10940 ffc1ffff f0001004
    [  259.362762] ieee1394: received packet: ffc10940 ffc1ffff f0001004
    [  259.362767] ieee1394: send packet local: ffc10960 ffc10000 00000000 01000000
    [  259.362771] ieee1394: received packet: ffc10960 ffc10000 00000000 01000000
    [  259.362967] raw1394:read_request called
    [  259.362971] ieee1394: send packet local: ffc10d40 ffc1ffff f0001008
    [  259.362975] ieee1394: received packet: ffc10d40 ffc1ffff f0001008
    [  259.362980] ieee1394: send packet local: ffc10d60 ffc10000 00000000 04000400
    [  259.362984] ieee1394: received packet: ffc10d60 ffc10000 00000000 04000400
    [  259.363208] raw1394:read_request called
    [  259.363212] ieee1394: send packet local: ffc11150 ffc1ffff f000100c 00100000
    [  259.363216] ieee1394: received packet: ffc11150 ffc1ffff f000100c 00100000
    [  259.363221] ieee1394: send packet local: ffc11170 ffc10000 00000000 00100000
    [  259.363226] ieee1394: received packet: ffc11170 ffc10000 00000000 00100000
    [  259.363432] raw1394:read_request called
    [  259.363436] ieee1394: send packet at S400: ffc00140 ffc1ffff f0000400
    [  259.363442] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=0, tcode=0x4, speed=2
    [  263.996636] ohci1394: fw-host0: Get PHY Reg timeout [0x05008100/0x00000000/100]
    [  264.146691] raw1394:read_request called
    [  264.146699] ieee1394: send packet at S400: ffc00540 ffc1ffff f0000400
    [  264.146706] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=1, tcode=0x4, speed=2
    [ 4308.927986] INFO: task gscanbus:9302 blocked for more than 120 seconds.
    [ 4308.927992] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
    [ 4308.927995] gscanbus      D 00000000  1928  9302   9291
    [ 4308.927999]        f6dfad9c 00000046 00000000 00000000 9c32bd2c 00000069 c1927798 c192a380 
    [ 4308.928005]        c192a380 c192a380 f62dc3e0 f62dc634 c5923380 00000000 f6dfa000 f6283540 
    [ 4308.928010]        f4c490a4 0004c0e3 00000000 f6dfad84 00000292 00000000 f4c4909c f6dfad9c 
    [ 4308.928015] Call Trace:
    [ 4308.928018]  [<c0a975cb>] ? next_complete_req+0x37/0x3f
    [ 4308.928027]  [<c0a99cbd>] raw1394_release+0x1ec/0x2e9
    [ 4308.928031]  [<c013d15a>] ? autoremove_wake_function+0x0/0x30
    [ 4308.928037]  [<c0189f92>] __fput+0xae/0x152
    [ 4308.928043]  [<c018a235>] fput+0x17/0x19
    [ 4308.928045]  [<c018788a>] filp_close+0x50/0x5a
    [ 4308.928049]  [<c012e392>] put_files_struct+0x64/0xa1
    [ 4308.928053]  [<c012e406>] __exit_files+0x37/0x3c
    [ 4308.928056]  [<c012f49e>] do_exit+0x215/0x62a
    [ 4308.928059]  [<c0135240>] ? __dequeue_signal+0x13/0x151
    [ 4308.928064]  [<c012f919>] do_group_exit+0x66/0x7d
    [ 4308.928067]  [<c0136d16>] get_signal_to_deliver+0x2c3/0x2e8
    [ 4308.928070]  [<c0104063>] do_notify_resume+0x89/0x6fa
    [ 4308.928074]  [<c013d211>] ? finish_wait+0x44/0x49
    [ 4308.928078]  [<c0a994e3>] ? raw1394_read+0xe5/0x134
    [ 4308.928081]  [<c013d15a>] ? autoremove_wake_function+0x0/0x30
    [ 4308.928085]  [<c0a993fe>] ? raw1394_read+0x0/0x134
    [ 4308.928088]  [<c0189743>] ? vfs_read+0x8a/0x131
    [ 4308.928091]  [<c0189bae>] ? sys_read+0x3b/0x60
    [ 4308.928095]  [<c0104af0>] work_notifysig+0x13/0x1b
    [ 4308.928098]  =======================
    [ 4308.928099] INFO: lockdep is turned off.
    [ 4442.072347] INFO: task gscanbus:9302 blocked for more than 120 seconds.
    [ 4442.072353] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" disables this message.
    [ 4442.072356] gscanbus      D 00000000  1928  9302   9291
    [ 4442.072360]        f6dfad9c 00000046 00000000 00000000 9c32bd2c 00000069 c1927798 c192a380 
    [ 4442.072366]        c192a380 c192a380 f62dc3e0 f62dc634 c5923380 00000000 f6dfa000 f6283540 
    [ 4442.072371]        f4c490a4 0004c0e3 00000000 f6dfad84 00000292 00000000 f4c4909c f6dfad9c 
    [ 4442.072376] Call Trace:
    [ 4442.072379]  [<c0a975cb>] ? next_complete_req+0x37/0x3f
    [ 4442.072388]  [<c0a99cbd>] raw1394_release+0x1ec/0x2e9
    [ 4442.072392]  [<c013d15a>] ? autoremove_wake_function+0x0/0x30
    [ 4442.072398]  [<c0189f92>] __fput+0xae/0x152
    [ 4442.072403]  [<c018a235>] fput+0x17/0x19
    [ 4442.072406]  [<c018788a>] filp_close+0x50/0x5a
    [ 4442.072409]  [<c012e392>] put_files_struct+0x64/0xa1
    [ 4442.072413]  [<c012e406>] __exit_files+0x37/0x3c
    [ 4442.072416]  [<c012f49e>] do_exit+0x215/0x62a
    [ 4442.072419]  [<c0135240>] ? __dequeue_signal+0x13/0x151
    [ 4442.072423]  [<c012f919>] do_group_exit+0x66/0x7d
    [ 4442.072426]  [<c0136d16>] get_signal_to_deliver+0x2c3/0x2e8
    [ 4442.072430]  [<c0104063>] do_notify_resume+0x89/0x6fa
    [ 4442.072434]  [<c013d211>] ? finish_wait+0x44/0x49
    [ 4442.072437]  [<c0a994e3>] ? raw1394_read+0xe5/0x134
    [ 4442.072441]  [<c013d15a>] ? autoremove_wake_function+0x0/0x30
    [ 4442.072444]  [<c0a993fe>] ? raw1394_read+0x0/0x134
    [ 4442.072447]  [<c0189743>] ? vfs_read+0x8a/0x131
    [ 4442.072451]  [<c0189bae>] ? sys_read+0x3b/0x60
    [ 4442.072454]  [<c0104af0>] work_notifysig+0x13/0x1b
    [ 4442.072457]  =======================
    [ 4442.072459] INFO: lockdep is turned off.

firecontrol seems to see the camera (it sees 4 nodes. I surmise the nodes
are the agere FW323 chip, the two repeaters and the camera). firecontrol says :
    firecontrol 0.2
    Copyright (C) 2002-2007 by Manfred Weihs <mweihs@users.sourceforge.net>
    This software comes with absolutely no warranty.

    No adapter specified!
    successfully got handle
    current generation number (driver): 1
    1 card(s) found
      nodes on bus:  4, card name: ohci1394
    using adapter 0
    found: 4 nodes on bus, local ID is 1, IRM is 1
    current generation number (adapter): 1

    entering command mode
    Type 'help' for more information!
    Command: 

Any suggestion ?

Philippe



