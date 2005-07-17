Message-ID: <42DAAD7A.50409@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: sbp2_remove() logs out before scsi lets go of the host
References: <42D6E1F3.1090100@s5r6.in-berlin.de> <42DA16DB.5000500@s5r6.in-berlin.de> <20050717170113.GC7883@phunnypharm.org>
In-Reply-To: <20050717170113.GC7883@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Jul 17 12:14:51 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Ben Collins wrote:
> That sounds like a good idea.

OK, I will send a patch one of these days.

> On Sun, Jul 17, 2005 at 10:29:15AM +0200, Stefan Richter wrote:
...
>>>Would it be possible to first remove the scsi host, then log out
>>>of the device?
...
>>Or perhaps better, add another failure case to
>>sbp2scsi_queuecommand(),
-- 
Stefan Richter
-=====-=-=-= -=== =---=
http://arcgraph.de/sr/



