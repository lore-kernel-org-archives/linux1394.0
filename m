Message-ID: <444427C1.7060800@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 4/7] sbp2: re-enable posted writes for status fifo
References: <tkrat.54c24e630f030212@s5r6.in-berlin.de> <tkrat.8119ec771a2cd7e6@s5r6.in-berlin.de> <tkrat.fd4f16ada3548b4f@s5r6.in-berlin.de> <tkrat.6c288bf3ab80645a@s5r6.in-berlin.de> <tkrat.53790e8c3c3ae40e@s5r6.in-berlin.de> <tkrat.7248fd66bcfd23ef@s5r6.in-berlin.de>
In-Reply-To: <tkrat.7248fd66bcfd23ef@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 17 16:43:01 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
>>Besides bringing back a very minor bandwidth tweak from Linux 2.6.15.x
>>and older, this also fixes an interoperability regression:
>>http://bugzilla.kernel.org/show_bug.cgi?id=6356
> 
> ...or actually I _hope_ it does. The bug submitter did not test
> this brand-new patch yet, he only confirmed that the patch in
> 2.6.16 which moved the FIFO above the middle address space was
> the culprit. I will report back here once I get feedback from
> the bug submitter.

After getting results, I am now planning to put another patch together 
which only contains the lowered physUpperBound for ohci1394 and modified 
start and end parameters in sbp2's call to 
hpsb_allocate_and_register_addrspace(). I will let the users with 
affected hardware test this reduced patch, then submit it directly to 
Linus (perhaps also to stable since PL-3507 is widely used today), then 
produce refreshed patches 1/7...7/7 to be applied after the new 
intermediate patch.

Or in other words, you don't need to hurry with integration of this 
"properties of address ranges" patchset since I'm planning to post a 
slight reordering of their changes soon.

(Nevertheless, review based on what I posted last week is of course very 
welcome.)
-- 
Stefan Richter
-=====-=-==- -=-- =--=-
http://arcgraph.de/sr/



