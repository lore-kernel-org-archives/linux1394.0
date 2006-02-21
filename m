Message-ID: <43FB6545.8080103@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [Bugme-new] [Bug 6114] New: Initio sbp2 causes: "slab error
 in cache_free_debugcheck(): cache `size-512(DMA)': double free, or memory
 outside" object was overwritten
References: <20060221040511.35b69d26.akpm@osdl.org>
In-Reply-To: <20060221040511.35b69d26.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 11:10:09 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: Ben Collins <bcollins@debian.org>, Jody McIntyre <scjody@modernduck.com>, linux1394-devel@lists.sourceforge.net

Andrew Morton wrote:
> Looks like something scribbled on the 512-byte buffer which
> sd_revalidate_disk() uses.

The reasons are (a) buggy firmware and (b) the SCSI stack using values 
computed from firmware-generated mode pages. Al Viro explained it here:
http://marc.theaimsgroup.com/?l=linux-scsi&m=114041584204851

We now have a preliminary patch:
"sbp2: update 36byte inquiry workaround (fix compatibility regression)"
http://www.kernel.org/git/?p=linux/kernel/git/scjody/ieee1394.git;a=commitdiff;h=99496037c6744fd938ffb8ccfc8fc91762322ff8

The patch description is somewhat of an understatement. As I found out 
after submission by own testing and thanks to help by a few bug 
reporters, the skip_ms_page_8 flag also prevents the slab error or even 
panic in interrupt.

I am 100% sure that the patch will work for the reporter of bug 6114 at 
bugzilla.kernel.org. However I will amend it RSN by a better detection 
of Initio bridges since somebody reported one with a different 
firmware_revision key value.
-- 
Stefan Richter
-=====-=-==- --=- =-=-=
http://arcgraph.de/sr/



