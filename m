Message-Id: <200304282130.h3SLUURo002025@hirsch.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: sbp2: initial bus scan gone
In-Reply-To: <20030428155650.07dd6d69.billfink@mindspring.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 28 14:31:23 2003
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 28 Apr, Bill Fink wrote:
> On Sun, 27 Apr 2003, Ben Collins wrote:
>> load sbp2
>> 	register with ieee1394 layer highlevel/protocol
>> 		ieee1394 layer calls add_host callbacks, registering a
>> 		template/host for each one
>> 			scsi detect callback
>> 			scsi scan
>> 		ieee1394 layer calls ud probe callbacks, registering
>> 		scsi devices
> So you seem to be saying the scsi scan is still being done.  The message
> I responded to indicated that it was not, which is what concerned me.

If I understand it correctly, the SCSI subsystem still runs the
bus scan, but the sbp2 host adapter has just an empty bus
attached to it at this moment. Devices are added to the bus later
by initiative of the ieee1394 mid level, after which an enforced
SCSI bus scan is due.

So this thread's subject is not completely accurate, sorry. :)
-- 
Stefan Richter
-=====-=--== -=-- ===--
http://arcgraph.de/sr/




