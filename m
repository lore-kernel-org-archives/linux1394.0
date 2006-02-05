Message-ID: <43E60ABF.8020908@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire disk write speeds
References: <43D426CE.2070803@snet.net> <43DE73CE.9030203@snet.net>	 <43DE742F.3020803@snet.net> <43DE8EEB.3090708@s5r6.in-berlin.de>	 <43E389B3.1000607@snet.net> <43E473A3.8080207@s5r6.in-berlin.de>	 <fd8d0180602050212jd3a5656h@mail.gmail.com>	 <43E5DC99.9030101@s5r6.in-berlin.de>	 <fd8d0180602050341x737d037au@mail.gmail.com>	 <43E5F0FA.3010009@s5r6.in-berlin.de> <fd8d0180602050530g2d716bffg@mail.gmail.com>
In-Reply-To: <fd8d0180602050530g2d716bffg@mail.gmail.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 06:29:06 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Barre <francois.barre@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

(please send responses always to the list)

Francois Barre wrote:
> 2006/2/5, Stefan Richter <stefanr@s5r6.in-berlin.de>:
[...]
>>I wondered if we should e.g. add an eh_timed_out handler which simply
>>writes to the SBP-2 target's "ring doorbell" register again. But if that
>>helped, it would just mean that we didn't do it right in the first place
>>when the command was enqueued. (Just thinking out loud.)
[...]
> Anyway you're right, sbp2 does not implement eh_timed_out, which is
> optional. We could at least send an appropriate log message, could do
> relevant actions, then return EH_NOT_HANDLED....
> Should I work on a patch for this ? Would that be relevant ? Could
> sbp2 resume thinks better that way ? I may play around a bit...
[...]

No, an eh_timed_out handler would only be useful if it could achieve 
anything which the abort handler couldn't. And I can't see what that 
could be beyond what I mentioned above. Except perhaps to extend the 
timeout period for commands which were enqueued before a bus reset and 
timed out before reconnection/ relogin. However the standard timeout of 
the SCSI stack has been sufficient in this situation, at least in my 
experience.
-- 
Stefan Richter
-=====-=-==- --=- --=-=
http://arcgraph.de/sr/



