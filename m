From: "H.S." <hs.samix@gmail.com>
Subject: Re: [PATCH] firewire: core: check for 1394a compliant IRM,
	fix inaccessibility of Sony camcorder
Date: Sun, 30 May 2010 14:03:14 -0400
Message-ID: <htu993$60f$1@dough.gmane.org>
References: <AANLkTimIFRbKWYjFd56acxT2A6nnH6l3-7Q_UyORnonW@mail.gmail.com>	<4C017477.8000008@s5r6.in-berlin.de>	<4C0284E7.3050803@s5r6.in-berlin.de>
	<tkrat.740b506673ccbf6d@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.740b506673ccbf6d@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

Stefan Richter wrote:
<SNIP>
> 
> The patch was generated against the latest kernel sources but is
> applicable with harmless line offsets to the 2.6.32.y stable kernel
> series too.  Hence it should be applicable to Debian's 2.6.32 sources as
> well.
> 
> H. S., could you please test this?

Yes, I can give it a shot. Please pardon this basic question, should I
be downloading the vanilla kernel source, patching it, compiling it and
then testing it? Or is there a precompiled binary available for download
(i368 or amd64) with this patch included? I admit I have never patched
and compiled a kernel before for testing a patch. I have, however,
compiled kernels numerous times quite a while ago (just for learning
objectives).



>  *If* this fixes the issue, may I add
> your mail address in a Tested-By signature to the changelog as described
> at
> http://git.kernel.org/?p=linux/kernel/git/torvalds/linux-2.6.git;a=blob;f=Documentation/SubmittingPatches;h=72651f788f4e3536149ef5e7ddfbed96a8f14d2f;hb=HEAD#l412
> ?


Sure, go ahead.





-- 

Please reply to this list only. I read this list on its corresponding
newsgroup on gmane.org. Replies sent to my email address are just
filtered to a folder in my mailbox and get periodically deleted without
ever having been read.




