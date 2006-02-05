Message-ID: <43E5DC99.9030101@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire disk write speeds
References: <43D426CE.2070803@snet.net> <43DA8B63.8040202@s5r6.in-berlin.de>	 <43DACB11.1070808@snet.net> <43DB3657.3000504@s5r6.in-berlin.de>	 <43DE73CE.9030203@snet.net> <43DE742F.3020803@snet.net>	 <43DE8EEB.3090708@s5r6.in-berlin.de> <43E389B3.1000607@snet.net>	 <43E473A3.8080207@s5r6.in-berlin.de> <fd8d0180602050212jd3a5656h@mail.gmail.com>
In-Reply-To: <fd8d0180602050212jd3a5656h@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 03:12:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Barre <francois.barre@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Francois Barre wrote:
> [moved from 1394-user]
>>I guess there were also "aborting sbp2 command" in the log before the
>>device was offlined.
> 
> BTW, speaking of "aborting sbp2 command", is there a way to make this
> message more verbose, I mean to log more stuff in
> sbp2.c:sbp2scsi_abort ?

Well, raise sbp2's debug level (see the top of sbp2.c) and/or add your 
own debug logging macros.

> I studied the func, and thought it could be interresting to trace the
> behaviour after the initial message (all the recovery stuff after),
> but I would like to know if there would be interesting data to show up
> from, let's say, SCpnt, actual command type (read ? write ?), fetch
> agent reset status, time for recovery, actual command queue for the
> driver, extra infos on pending commands...
> Generally speaking, I think it could be relevant to show up how the
> code manages -or not- to handle a read or write error from devices, I
> guess.
> I beg all of you pardon, but I'm pretty new to sbp2 and 1394 code,
> however I would wish to investigate more on it...

Everyone who finds something out about it is most welcome. BTW, in case 
you didn't know already, here is the spec: 
http://www.t10.org/drafts.htm#IEEE_1394

BTW, I suspect the problem might not necessarily be errors at the target 
or "on the wire" but rather failures of sbp2 to properly notify the 
target _or_ to translate status writes into SCSI command completion. I 
also don't think the implementation of sbp2scsi_abort is the problem. I 
suspect most of SCSI command timeouts should not happen in the first 
place (except for real device errors or real communications errors of 
course); they might be caused when sbp2 enqueues commands and notifies 
the target or when sbp2 receives status writes.
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



