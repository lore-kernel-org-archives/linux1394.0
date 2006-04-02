Message-ID: <44301B75.80901@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I
 could do this)
References: <20060331181814.60b65ea3.akpm@osdl.org> <200604011958.52806.gene.heskett@verizon.net> <442F9EDD.5050205@s5r6.in-berlin.de> <200604021407.04498.gene.heskett@verizon.net>
In-Reply-To: <200604021407.04498.gene.heskett@verizon.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  2 11:45:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gene.heskett@verizononline.net
Cc: linux1394-devel@lists.sourceforge.net

Gene Heskett wrote:
> On Sunday 02 April 2006 05:52, Stefan Richter wrote:
...
>>you could try to leave userspace as it is but build a
>>2.6.12 kernel for the times you want to run kino.
>>
>>BTW, the code path which fails for you is via the older isochronous
>>API as far as I understand (don't trust me on that), which will
>>eventually be phased out in favor of the newer rawiso API.
> 
> I guess I only have one question then: Why was something which worked 
> very well indeed, thrown out like the baby with the bath water?
...
> If it was change for good reasons, I'll buy 
> it, but if it was change just for the sake of change, it was a bad 
> move, particularly if it has existed in this broken state since 2.6.13.
...

Sorry, my remark was obviously misleading. As mentioned earlier, there 
was obviously a regression in isochronous _transmission_ from 2.6.12 to 
2.6.13 which was of course not deliberate. This has not been debugged 
yet. However the problem with isochronous _reception_ which you are 
seeing may not be related to this. Nevertheless Linux 2.6.12 may be a 
good point for you to try to get a working system back.

The fact that the problem apparently happened in a soon obsolete API is 
unfortunate (for you) because the fellow developers may be less 
motivated to look into this, expecting that soon (how soon?) all major 
1394 applications will have switched to the new API. However I don't 
really know what I'm talking about here. It's not my field of expertise 
at all.

It's sad but true that regressions happen and remain undiscovered/ 
unfixed for some time. That's apparently because not many people test 
new software, especially kernels. (And because of chronic shortage of 
people who are able to provide fixes.)

About your broken library updates: Can't you revert to RPMs of your distro?
-- 
Stefan Richter
-=====-=-==- -=-- ---=-
http://arcgraph.de/sr/



