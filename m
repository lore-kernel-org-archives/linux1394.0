From: murray evans <m.evans@rdg.ac.uk>
Subject: Re: multiple cameras on firewire
Message-ID: <ckosb5$p80$1@sea.gmane.org>
References: <ckjjlq$kk6$1@sea.gmane.org> <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org> <cklgeb$qsd$1@sea.gmane.org> <cklhib$tlc$1@sea.gmane.org> <ckm3m2$kjv$1@sea.gmane.org> <18827.64.6.108.100.1097781500.squirrel@www.dennedy.org> <ckobod$5fq$1@sea.gmane.org> <25296.64.6.108.100.1097843003.squirrel@www.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 15 09:05:13 2004
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

dan@dennedy.org wrote:

>>> murray wrote:
>> Okay, the output from plugctl is:
>>
>> oMPR .plugs=3 .bcast_channel=63
>> oPCR .online=1 .bcast_connection=1 .n_p2p_connections=0
>> oPCR .data_rate=0 .overhead_id==480?1 .channel=63 .payload=122
>> oPCR .online=1 .bcast_connection=1 .n_p2p_connections=1
>> oPCR .data_rate=0 .overhead_id==480?1 .channel=63
>>
> 
> hmm.. yes, it does not seem to have accepted it, or it only accepted part
> of the changes, which is odd. In the same area where you edited plugctl.c,
> restore the line "o_pcr.bcast_connection=1;" but change the value to "0".
> Channel might have been stuck at 63 since we did not turn off broadcast
> connection.

That certainly let the channels change.

Well, it seems that that is just too much for the bus, as while dvgrab will
access each camera, it just blurts out about dropping frames, so I can only
assume I've run out of bandwidth. Can't adjust the camera resolution and
framerate, so I have a feeling this could be the end as far as going with
one firewire card...




