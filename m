From: murray evans <m.evans@rdg.ac.uk>
Subject: Re: multiple cameras on firewire
Message-ID: <ckobod$5fq$1@sea.gmane.org>
References: <ckjjlq$kk6$1@sea.gmane.org> <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org> <cklgeb$qsd$1@sea.gmane.org> <cklhib$tlc$1@sea.gmane.org> <ckm3m2$kjv$1@sea.gmane.org> <18827.64.6.108.100.1097781500.squirrel@www.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 15 04:21:22 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

dan@dennedy.org wrote:

> murray wrote:
>> Node 0
>> -------
>> oMPR #plugs=3, data rate=0, broadcast channel=63
>> oPCR[0] online=1, #bcast connections=1, #p2p connections=0
>>        channel=63, data rate=0, overhead id=15, payload=122
> 
> looks like your camera is capable! it is okay if the other camera is fixed
> at broadcast channel 63 (as long as you are only using 2 cameras, use of 3
> cameras on the bus at the same time is dodgy due to the capped 100mbps
> rate of DV :-\). In libavc1394, edit test/plugctl.c. On line 115, change:
> o_pcr.bcast_connection=1;
> 
> to:
> 
> o_pcr.n_p2p_connections = 1;
> o_pcr.channel = 0;
> 
> Save, compile and execute as:
> test/plugctl 0 start_tx
> 
> This assumes your camera is still Node 0, which it is according to the
> plugreport. It can be different though each time you (re)plug anything on
> the firewire bus.
> In dvgrab, you will capture by adding the option "--channel 0"
> Each time you replug a device on the firewire bus, the cameras plug
> information will most likely reset back to factory default and you will
> need to rerun the utility. Next, you can try to connect the other camera
> and run 2 instances of dvgrab--one using channel 0 and the other the
> default of 63.
> 
> 
> 
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: IT Product Guide on ITManagersJournal
> Use IT products in your business? Tell us what you think of them. Give us
> Your Opinions, Get Free ThinkGeek Gift Certificates! Click to find out
> more http://productguide.itmanagersjournal.com/guidepromo.tmpl


Okay, the output from plugctl is:

oMPR .plugs=3 .bcast_channel=63
oPCR .online=1 .bcast_connection=1 .n_p2p_connections=0
oPCR .data_rate=0 .overhead_id==480?1 .channel=63 .payload=122
oPCR .online=1 .bcast_connection=1 .n_p2p_connections=1
oPCR .data_rate=0 .overhead_id==480?1 .channel=63



and thus plugreport gives (I've got both cameras plugged in now):

Host Adapter 0
==============

Node 0
-------
oMPR #plugs=3, data rate=0, broadcast channel=63
oPCR[0] online=1, #bcast connections=1, #p2p connections=1
        channel=63, data rate=0, overhead id=15, payload=122
oPCR[1] online=0, #bcast connections=0, #p2p connections=0
        channel=0, data rate=0, overhead id=0, payload=0
oPCR[2] online=0, #bcast connections=0, #p2p connections=0
        channel=0, data rate=0, overhead id=0, payload=0
iMPR #plugs=3, data rate=0
iPCR[0] online=0, #bcast connections=0, #p2p connections=0
        channel=0
iPCR[1] online=0, #bcast connections=0, #p2p connections=0
        channel=0
iPCR[2] online=0, #bcast connections=0, #p2p connections=0
        channel=0
Node 1
-------
oMPR #plugs=3, data rate=0, broadcast channel=63
oPCR[0] online=1, #bcast connections=0, #p2p connections=0
        channel=63, data rate=0, overhead id=15, payload=122
oPCR[1] online=0, #bcast connections=0, #p2p connections=0
        channel=0, data rate=0, overhead id=0, payload=0
oPCR[2] online=0, #bcast connections=0, #p2p connections=0
        channel=0, data rate=0, overhead id=0, payload=0
iMPR #plugs=3, data rate=0
iPCR[0] online=0, #bcast connections=0, #p2p connections=0
        channel=0
iPCR[1] online=0, #bcast connections=0, #p2p connections=0
        channel=0
iPCR[2] online=0, #bcast connections=0, #p2p connections=0
        channel=0
Node 2
-------
libplug1394 error: error reading oMPR
libplug1394 error: error reading iMPR


which doesn't seem any different. And equally, dvgrab finds
nothing on channel 0.

Is there a nice document that can explain all this stuff?
Does this mean that it's not possible with these cameras?
If there were a second firewire card in the machine, would that make a
difference?

Thank's for being so helpful so far.




