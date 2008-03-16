Date: Sun, 16 Mar 2008 16:19:27 +0100
From: Philippe De Muyter <phdm@localhost>
Subject: Re: optic fiber repeaters support status
Message-ID: <20080316151927.GA3167@frolo.macqel>
References: <47D466A5.9000804@s5r6.in-berlin.de>
	<20080310111133.GA8401@netgate.macqel>
	<20080310113241.GA9998@netgate.macqel>
	<20080310115231.GA10136@netgate.macqel>
	<1205156284.6030.63.camel@spiff>
	<20080310144654.GA11316@netgate.macqel>
	<47D57BD6.9090507@s5r6.in-berlin.de>
	<47D64DB4.4020808@s5r6.in-berlin.de>
	<20080314235829.GA8338@frolo.macqel>
	<47DB9A0E.20701@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <47DB9A0E.20701@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>, Damien Douxchamps <ddouxcha@is.naist.jp>

Hi Stephan,

On Sat, Mar 15, 2008 at 10:42:38AM +0100, Stefan Richter wrote:
> Philippe De Muyter wrote:
>>     [  263.996636] ohci1394: fw-host0: Get PHY Reg timeout 
>> [0x05008100/0x00000000/100]
>
> This needs to be fixed.  (Even the text of the log message is bad in so far 
> as it doesn't clearly say that PHY register access failed.)
>
> Philippe, this timeout did not happen if you only have 1394a devices 
> plugged in, right?

Right.  I cannot verify now there were no messages, but gscanbus and coriander
worked perfectly when the camera was connected directly to the computer,
thus without repeaters.

>
>>     [  264.146691] raw1394:read_request called
>>     [  264.146699] ieee1394: send packet at S400: ffc00540 ffc1ffff 
>> f0000400
>>     [  264.146706] ohci1394: fw-host0: Inserting packet for node 
>> 0-00:1023, tlabel=1, tcode=0x4, speed=2
>>     [ 4308.927986] INFO: task gscanbus:9302 blocked for more than 120 
>> seconds.
>>     [ 4308.927992] "echo 0 > /proc/sys/kernel/hung_task_timeout_secs" 
>> disables this message.
>>     [ 4308.927995] gscanbus      D 00000000  1928  9302   9291
>>     [ 4308.927999]        f6dfad9c 00000046 00000000 00000000 9c32bd2c 
>> 00000069 c1927798 c192a380     [ 4308.928005]        c192a380 c192a380 
>> f62dc3e0 f62dc634 c5923380 00000000 f6dfa000 f6283540     [ 4308.928010]   
>>      f4c490a4 0004c0e3 00000000 f6dfad84 00000292 00000000 f4c4909c 
>> f6dfad9c     [ 4308.928015] Call Trace:
>>     [ 4308.928018]  [<c0a975cb>] ? next_complete_req+0x37/0x3f
>>     [ 4308.928027]  [<c0a99cbd>] raw1394_release+0x1ec/0x2e9
>>     [ 4308.928031]  [<c013d15a>] ? autoremove_wake_function+0x0/0x30
>>     [ 4308.928037]  [<c0189f92>] __fput+0xae/0x152
>>     [ 4308.928043]  [<c018a235>] fput+0x17/0x19
>>     [ 4308.928045]  [<c018788a>] filp_close+0x50/0x5a
>>     [ 4308.928049]  [<c012e392>] put_files_struct+0x64/0xa1
>>     [ 4308.928053]  [<c012e406>] __exit_files+0x37/0x3c
>>     [ 4308.928056]  [<c012f49e>] do_exit+0x215/0x62a
>>     [ 4308.928059]  [<c0135240>] ? __dequeue_signal+0x13/0x151
>>     [ 4308.928064]  [<c012f919>] do_group_exit+0x66/0x7d
>>     [ 4308.928067]  [<c0136d16>] get_signal_to_deliver+0x2c3/0x2e8
>>     [ 4308.928070]  [<c0104063>] do_notify_resume+0x89/0x6fa
>>     [ 4308.928074]  [<c013d211>] ? finish_wait+0x44/0x49
>>     [ 4308.928078]  [<c0a994e3>] ? raw1394_read+0xe5/0x134
>>     [ 4308.928081]  [<c013d15a>] ? autoremove_wake_function+0x0/0x30
>>     [ 4308.928085]  [<c0a993fe>] ? raw1394_read+0x0/0x134
>>     [ 4308.928088]  [<c0189743>] ? vfs_read+0x8a/0x131
>>     [ 4308.928091]  [<c0189bae>] ? sys_read+0x3b/0x60
>>     [ 4308.928095]  [<c0104af0>] work_notifysig+0x13/0x1b
>>     [ 4308.928098]  =======================
>>     [ 4308.928099] INFO: lockdep is turned off.
>
> Interesting.  A deadlock, certainly caused by the controller's inability to 
> transmit packets.  (Packet is inserted but not sent.)  In theory, gscanbus 
> should get a send error either immediately or at least after split 
> transaction timeout.
>
>> firecontrol seems to see the camera (it sees 4 nodes. I surmise the nodes
>> are the agere FW323 chip, the two repeaters and the camera). firecontrol 
>> says :
>>     firecontrol 0.2
>>     Copyright (C) 2002-2007 by Manfred Weihs 
>> <mweihs@users.sourceforge.net>
>>     This software comes with absolutely no warranty.
>>     No adapter specified!
>>     successfully got handle
>>     current generation number (driver): 1
>>     1 card(s) found
>>       nodes on bus:  4, card name: ohci1394
>>     using adapter 0
>>     found: 4 nodes on bus, local ID is 1, IRM is 1
>
> Well, if you then enter a command into firecontrol like
>
>     r . 0 0xfffff0000400 4
>
> which tries to read the beginning of the config ROM of the node with PHY ID 
> 0 (IOW will attempt to send a quadlet read request packet to node 
> 0-00:1023), then firecontrol will probably hang like gscanbus. firecontrol 
> got the information about the number of nodes etc. from the information 
> which ohci1394 + ieee1394 collected from the last self ID complete event.  
> So ohci1394's selfID reception still works, but asynchronous transmission 
> doesn't, after encountering the PHY register problem.

You're right. I get :
[ 7573.979002] raw1394:read_request called
[ 7573.979002] ieee1394: send packet at S400: ffc00940 ffc1ffff f0000400
[ 7573.979002] ohci1394: fw-host0: Inserting packet for node 0-00:1023, tlabel=2, tcode=0x4, speed=2


Philippe



