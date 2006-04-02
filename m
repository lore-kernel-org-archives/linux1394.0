From: Gene Heskett <gene.heskett@verizon.net>
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I could
 do this)
In-reply-to: <442F9EDD.5050205@s5r6.in-berlin.de>
Reply-to: gene.heskett@verizononline.net
Message-id: <200604021407.04498.gene.heskett@verizon.net>
MIME-version: 1.0
References: <20060331181814.60b65ea3.akpm@osdl.org>
 <200604011958.52806.gene.heskett@verizon.net>
 <442F9EDD.5050205@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  2 11:08:01 2006
Content-type: text/plain; charset=us-ascii
Content-transfer-encoding: 7bit
Content-disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sunday 02 April 2006 05:52, Stefan Richter wrote:
>Gene Heskett wrote:
>> Sorted that, now ./configure exits because my libglade-2.3.5 is way
>> too old.
>> Finally, on the 2nd page of google hits, find a 2.5.1, and now its
>> in dependency hell:
>
>...
>
>> Is there any hope for this, or do I nuke this with an FC5 install,
>> which means I'll be 2 months getting back to this job by the time I
>> have all FC5's warts fixed...
>
>I don't know how good FC5 is. If you cannot create a parallel
>installation, you could try to leave userspace as it is but build a
>2.6.12 kernel for the times you want to run kino.
>
>BTW, the code path which fails for you is via the older isochronous
> API as far as I understand (don't trust me on that), which will
> eventually be phased out in favor of the newer rawiso API.

I guess I only have one question then: Why was something which worked 
very well indeed, thrown out like the baby with the bath water?

Because it did work very well indeed, no dropped frames could ever be 
detected in the about 22 minutes of wedding video I shot, edited out my 
hand held shakes and made video cd's out of for the family, who were 
happy as a pig in **** over it.

Yeah, I'm a bit upset.  Now I've updated the libraw1394 stuff, and the 
libdv stuff, and installed the iec6*** stuff, which it appears did 
break kino even worse than the kernel changes, and system backups only 
reach back about 3 weeks.  If it was change for good reasons, I'll buy 
it, but if it was change just for the sake of change, it was a bad 
move, particularly if it has existed in this broken state since 2.6.13.

And whats the deal with this list server?, the lag is measured in hours 
from post to echo.  Average lag was about 3.5 hours yesterday.  You 
can't expect to carry on a 'hands on' conversation under these 
conditions.  By the time this 2:07 pm EDT post gets back to you, you'll 
be in bed for the night.

-- 
Cheers, Gene
People having trouble with vz bouncing email to me should add the word
'online' between the 'verizon', and the dot which bypasses vz's
stupid bounce rules.  I do use spamassassin too. :-)
Yahoo.com and AOL/TW attorneys please note, additions to the above
message by Gene Heskett are:
Copyright 2006 by Maurice Eugene Heskett, all rights reserved.



