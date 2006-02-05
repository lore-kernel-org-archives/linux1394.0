Message-ID: <43E5F0FA.3010009@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire disk write speeds
References: <43D426CE.2070803@snet.net> <43DACB11.1070808@snet.net>	 <43DB3657.3000504@s5r6.in-berlin.de> <43DE73CE.9030203@snet.net>	 <43DE742F.3020803@snet.net> <43DE8EEB.3090708@s5r6.in-berlin.de>	 <43E389B3.1000607@snet.net> <43E473A3.8080207@s5r6.in-berlin.de>	 <fd8d0180602050212jd3a5656h@mail.gmail.com>	 <43E5DC99.9030101@s5r6.in-berlin.de> <fd8d0180602050341x737d037au@mail.gmail.com>
In-Reply-To: <fd8d0180602050341x737d037au@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 04:40:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Barre <francois.barre@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Francois Barre wrote:
> Well, I was thinking of too-long bus resets, too-long drive wakeup, or
> fuzz-on-the-line problems.

By far most if not all of fuzz-on-the-line problems should be corrected 
or at least logged by lower levels.

> On my actual setup (3 drives on raid5 over sbp2), I encounter some
> abort command messages that all seem to be corrected. I would only
> know why they appeared, how they were corrected, and how they could
> not be corrected.
> Anyway, seems like all scsi timeout commands fails here, (i.e.
> sbp2scsi_abort() ), or am I wrong ?

The lifecycle of a SCSI command within Linux' SCSI stack seems quite 
complicated. The SCSI stack's error handling is explained in 
Documentation/scsi/scsi_eh.txt. When a command times out, the 
eh_timed_out handler of the SCSI low-level driver is called first, if it 
exists. This is not used by sbp2 so far. Then the command is enqueued in 
the SCSI stack's error handler thread's own queue. From there, a cascade 
of low-level driver callbacks is tried; first the abort handler, then 
device reset handler, bus reset handler, host reset handler. (Bus resets 
and host resets have no meaning for the SBP-2 transport, therefore sbp2 
does not implement them.)

I wondered if we should e.g. add an eh_timed_out handler which simply 
writes to the SBP-2 target's "ring doorbell" register again. But if that 
helped, it would just mean that we didn't do it right in the first place 
when the command was enqueued. (Just thinking out loud.)

> BTW, is there a may to decode this infamous hex scsi command (the
> SCpnt stuff ?). Stuff in drivers/scsi/constants.c is really obscure at
> first sight, you know, so if some magic func exists, I would be glad
> to use it !

Configure the kernel for "Verbose SCSI error reporting", i.e. 
CONFIG_SCSI_CONSTANTS=y. Decodes SCSI commands at least partially.
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



