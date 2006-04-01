Message-ID: <442E4FC8.3060305@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: 2.6.16.1 (1) vs ieee1394 (0)  HELP! (I told the missus I
 could do this)
References: <20060331181814.60b65ea3.akpm@osdl.org>
In-Reply-To: <20060331181814.60b65ea3.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr  1 02:05:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Gene Heskett <gene.heskett@verizon.net>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net

> Date: Fri, 31 Mar 2006 18:12:26 -0500
> From: Gene Heskett <gene.heskett@verizon.net>
> To: linux kernel mailing list <linux-kernel@vger.kernel.org>
...
> its blank and kino is locked up, needing kde's emergency kill 
> the process to kill it when I click on the closing x.
...
> Mar 31 17:31:28 coyote kernel: ohci1394: fw-host0: Waking dma ctx=0 ... 
> processing is probably too slow
...
> The last time I ran this config to do some movie editing of a wedding, 
> along about June of last year, it all Just Worked.
...

If it is a kernel regression, then it may have happened already after 
2.6.12 = before 2.6.13. That is, there were two or three users who 
reported a post 2.6.12 regression of isochronous transmission which has 
not been debugged yet. I don't know if reception is similarly affected.

(I don't run any isochronous applications myself.)
-- 
Stefan Richter
-=====-=-==- -=-- ----=
http://arcgraph.de/sr/



