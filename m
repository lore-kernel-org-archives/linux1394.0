Message-ID: <442F9EDD.5050205@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I
 could do this)
References: <20060331181814.60b65ea3.akpm@osdl.org> <200604011402.25604.gene.heskett@verizon.net> <442EDF0D.1030000@s5r6.in-berlin.de> <200604011958.52806.gene.heskett@verizon.net>
In-Reply-To: <200604011958.52806.gene.heskett@verizon.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Apr  2 01:54:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: gene.heskett@verizononline.net
Cc: linux1394-devel@lists.sourceforge.net

Gene Heskett wrote:
> Sorted that, now ./configure exits because my libglade-2.3.5 is way too 
> old.
> Finally, on the 2nd page of google hits, find a 2.5.1, and now its in 
> dependency hell:
...
> Is there any hope for this, or do I nuke this with an FC5 install, which 
> means I'll be 2 months getting back to this job by the time I have all 
> FC5's warts fixed...

I don't know how good FC5 is. If you cannot create a parallel 
installation, you could try to leave userspace as it is but build a 
2.6.12 kernel for the times you want to run kino.

BTW, the code path which fails for you is via the older isochronous API 
  as far as I understand (don't trust me on that), which will eventually 
be phased out in favor of the newer rawiso API.
-- 
Stefan Richter
-=====-=-==- -=-- ---=-
http://arcgraph.de/sr/



