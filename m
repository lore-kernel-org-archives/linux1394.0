Message-ID: <44DB6C97.5090602@s5r6.in-berlin.de>
Date: Thu, 10 Aug 2006 19:27:51 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: firewire issues w/ 2.6...
References: <44DB271B.1020000@lewis.ch>
In-Reply-To: <44DB271B.1020000@lewis.ch>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: michael@lewis.ch
Cc: linux1394-devel@lists.sourceforge.net, kylepablo@berkeley.edu

Michael W. Lewis wrote:
> Hello Kyle,
> 
> Did you ever get a resolution to this problem?
> 
> I have a Novell/SuSE 10.1 and it is giving me the same
> pains. I can't see what is reprobing the bus and causing
> existing devices to be "re-installed".

Bus resets do. Bus resets happen if something is plugged in or out, 
connected devices are switched on or off, connected devices make 
internal functional units available or unavailable, a bus managing 
software issues bus resets --- or if there are electric problems 
(electromagnetic interference or otherwise very bad signal quality or 
unstable ICs).

> I also keep getting "new" scsi host adapters. After two
> hours its up to scsi24 (and /dev/sdx)!!!

If the bus reset condition remains as short as it normally should do, 
ieee1394 and sbp2 are able to reconnect an existing unit to the same 
device file.

But if ieee1394 cannot determine the GUID of a node after bus reset or 
if sbp2 cannot reconnect or re-login, then the device file will 
inevitably vanish (provided the last user closed it). If the FireWire 
unit is discovered again later, a new SCSI host and device file will be 
created for it. The SCSI stack will inevitably hand out a new host 
number but that shouldn't bother anybody because the H:C:I:L tuple as 
known from SCSI Parallel Interface is meaningless for all other SCSI 
transports anyway.

I am thinking about extending sbp2 to keep a suspended unit around for a 
limited time in case ieee1394 discovers it again, e.g. if a cable was 
inadvertently pulled out but plugged back in quickly.

> SuSE 9.x didn't do this...

Did you run it on the exact same hardware? What kernel was it based on?

> This message may contain privileged and/or confidential
> information.

Then you shouldn't send it to lists.sourceforge.net. :-)
-- 
Stefan Richter
-=====-=-==- =--- -=-=-
http://arcgraph.de/sr/



