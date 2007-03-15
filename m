Message-ID: <45F8F380.2090600@s5r6.in-berlin.de>
Date: Thu, 15 Mar 2007 08:19:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [Bugme-new] [Bug 8198] New: udevd triggers oops when walking
	through /sys
References: <200703150049.l2F0nwDN021600@fire-2.osdl.org>
	<20070314184922.b9252598.akpm@linux-foundation.org>
In-Reply-To: <20070314184922.b9252598.akpm@linux-foundation.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, bugme-daemon@bugzilla.kernel.org

Andrew Morton wrote:
>> On Wed, 14 Mar 2007 17:49:58 -0700 bugme-daemon@bugzilla.kernel.org wrote:
>> http://bugzilla.kernel.org/show_bug.cgi?id=8198
> 
> Looking at the full dmesg I'm thinking that eth1394 might be the
> culprit here.

I have doubts.

BUG: unable to handle kernel paging request at virtual address 6b6b6e6b
EIP is at module_put+0x20/0x52

How can this happen?


Since Linux 2.6.19.y seems to work for the reporter, we had these two
commits between .19 and .20 touching eth1394:

"slab: remove kmem_cache_t"
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blobdiff;f=drivers/ieee1394/eth1394.c;h=27d6c642415dd16af7d94bc81150c2137c1652ac;hp=31e5cc49d61a01899cea3e6d5220809f2b889be7;hb=e18b890bb0881bbab6f4f1a6cd20d9c60d66b003;hpb=441e143e95f5aa1e04026cb0aa71c801ba53982f
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blobdiff;f=drivers/ieee1394/eth1394.c;h=27d6c642415dd16af7d94bc81150c2137c1652ac;hp=31e5cc49d61a01899cea3e6d5220809f2b889be7

"ieee1394: Consolidate driver registering"
http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff;h=ed30c26ee809b060f437fd9f1b3453e1d0375e32

The latter actually added the link
/sys/bus/ieee1394/drivers/eth1394/module -> ../../../../module/eth139
i.e. to /sys/module/eth139.

OpenSUSE have a patch in their 10.2 kernel (2.6.18.2-34) which adds the
symlink too. I haven't heard of a similar bug report yet. Having the
symlink is obviously correct. Why a process walking sysfs triggers an
oops (suspectedly) after that change is anyones guess. I tend to think
it is another sysfs race.
-- 
Stefan Richter
-=====-=-=== --== -====
http://arcgraph.de/sr/



