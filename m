Message-ID: <18827.64.6.108.100.1097781500.squirrel@www.dennedy.org>
Subject: Re: multiple cameras on firewire
From: <dan@dennedy.org>
In-Reply-To: <ckm3m2$kjv$1@sea.gmane.org>
References: <ckjjlq$kk6$1@sea.gmane.org>
        <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org>
        <cklgeb$qsd$1@sea.gmane.org>
        <cklhib$tlc$1@sea.gmane.org>
        <ckm3m2$kjv$1@sea.gmane.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Oct 14 12:25:45 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: m.evans@rdg.ac.uk
Cc: linux1394-devel@lists.sourceforge.net

murray wrote:
> Node 0
> -------
> oMPR #plugs=3, data rate=0, broadcast channel=63
> oPCR[0] online=1, #bcast connections=1, #p2p connections=0
>        channel=63, data rate=0, overhead id=15, payload=122

looks like your camera is capable! it is okay if the other camera is fixed
at broadcast channel 63 (as long as you are only using 2 cameras, use of 3
cameras on the bus at the same time is dodgy due to the capped 100mbps
rate of DV :-\). In libavc1394, edit test/plugctl.c. On line 115, change:
o_pcr.bcast_connection=1;

to:

o_pcr.n_p2p_connections = 1;
o_pcr.channel = 0;

Save, compile and execute as:
test/plugctl 0 start_tx

This assumes your camera is still Node 0, which it is according to the
plugreport. It can be different though each time you (re)plug anything on
the firewire bus.
In dvgrab, you will capture by adding the option "--channel 0"
Each time you replug a device on the firewire bus, the cameras plug
information will most likely reset back to factory default and you will
need to rerun the utility. Next, you can try to connect the other camera
and run 2 instances of dvgrab--one using channel 0 and the other the
default of 63.






