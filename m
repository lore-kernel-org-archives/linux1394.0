Message-ID: <25296.64.6.108.100.1097843003.squirrel@www.dennedy.org>
Subject: Re: multiple cameras on firewire
From: <dan@dennedy.org>
In-Reply-To: <ckobod$5fq$1@sea.gmane.org>
References: <ckjjlq$kk6$1@sea.gmane.org>
        <45592.64.6.108.100.1097684816.squirrel@www.dennedy.org>
        <cklgeb$qsd$1@sea.gmane.org>
        <cklhib$tlc$1@sea.gmane.org>
        <ckm3m2$kjv$1@sea.gmane.org>
        <18827.64.6.108.100.1097781500.squirrel@www.dennedy.org>
        <ckobod$5fq$1@sea.gmane.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 15 05:31:39 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: m.evans@rdg.ac.uk
Cc: linux1394-devel@lists.sourceforge.net

>> murray wrote:
> Okay, the output from plugctl is:
>
> oMPR .plugs=3 .bcast_channel=63
> oPCR .online=1 .bcast_connection=1 .n_p2p_connections=0
> oPCR .data_rate=0 .overhead_id==480?1 .channel=63 .payload=122
> oPCR .online=1 .bcast_connection=1 .n_p2p_connections=1
> oPCR .data_rate=0 .overhead_id==480?1 .channel=63
>

hmm.. yes, it does not seem to have accepted it, or it only accepted part
of the changes, which is odd. In the same area where you edited plugctl.c,
restore the line "o_pcr.bcast_connection=1;" but change the value to "0".
Channel might have been stuck at 63 since we did not turn off broadcast
connection.
> Is there a nice document that can explain all this stuff?

Just the IEC 61883-1 specification and the open source code you are
playing with including the new libiec61883 in linux1394.org subversion.
libiec61833 contains this unreleased code from libavc1394 with some
changes, but the low level plug access is not exposed to applications. The
plug API is wrapped within something called Connection Management
Procedures, which is also part of IEC 61883-1.
> Does this mean that it's not possible with these cameras?

No, I think it looks very promising. If the bcast_connection=0 does not
work, then I will become less optimistic ;-)
> If there were a second firewire card in the machine, would that make a
> difference?

Oh, definitely, no problem there at all! There is a dvgrab option called
--interface to address a particular host adapter.






