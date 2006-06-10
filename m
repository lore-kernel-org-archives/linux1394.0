Message-ID: <448AE12E.5060002@s5r6.in-berlin.de>
Date: Sat, 10 Jun 2006 17:11:42 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] kthread conversion: convert ieee1394 from kernel_thread
References: <20060610143100.GA15536@sergelap.austin.ibm.com>
	<20060610144205.GA13850@infradead.org>
In-Reply-To: <20060610144205.GA13850@infradead.org>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Christoph Hellwig <hch@infradead.org>, "Serge E. Hallyn" <serue@us.ibm.com>
Cc: weihs@ict.tuwien.ac.at, linux1394-devel@lists.sourceforge.net, bcollins@debian.org, "Eric W. Biederman" <ebiederm@xmission.com>, lkml <linux-kernel@vger.kernel.org>

Christoph Hellwig wrote:
> On Sat, Jun 10, 2006 at 09:31:00AM -0500, Serge E. Hallyn wrote:
> 
>>Convert ieee1394 from using deprecated kernel_thread to
>>kthread api.
>>
>>Compiles fine, but unfortunately I am unable to test.
> 
> 
> This patch does various things wrong or at least suboptimal.  See
> '[PATCH] ieee1394_core: switch to kthread API' sent to the ieee1394-devel
> list on the 14th of April for a patch the gets the formalisms right,
> although I wasn't able to test it either.

The patch Christoph is referring to, together with a small fix by Andrew 
Morton, is in -mm and is IMO ready to go into Linux 2.6.18. However this 
patch converts only the khpsbpkt (packet/ transactions handler), not the 
knodemgrd (bus management and protocol driver dispatcher).

Serge, could you reduce your patch to the nodemgr part and resubmit? A 
diff against current -mm would be most welcome. If you develop on top of 
Linus' tree, you could get current 1394 subsystem code which is almost 
identical to latest -mm here:
http://me.in-berlin.de/~s5r6/linux1394/updates/

Thanks,
-- 
Stefan Richter
-=====-=-==- -==- -=-=-
http://arcgraph.de/sr/



