Message-ID: <43FB9FE5.8070309@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Fw: [Bugme-new] [Bug 6114] New: Initio sbp2 causes: "slab error
 in cache_free_debugcheck(): cache `size-512(DMA)': double free, or memory
 outside" object was overwritten
References: <20060221040511.35b69d26.akpm@osdl.org>	<43FB6545.8080103@s5r6.in-berlin.de>	<43FB67BD.7030101@s5r6.in-berlin.de> <20060221134543.5f844d7c.akpm@osdl.org>
In-Reply-To: <20060221134543.5f844d7c.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 21 15:20:03 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: bcollins@debian.org, scjody@modernduck.com, linux1394-devel@lists.sourceforge.net

Andrew Morton wrote:
> Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
>>PS: The patch already made it into 2.6.16-rc4-mm1. I notified the 
>>submitter of the bug.
> 
> OK, thanks.  Could you please take care of getting whatever you think is
> suitable into 2.6.16?  Send me whatever you think we'll need, put big
> flashing lights on it, etc?

Sure enough. Meanwhile I got mail from Bernhard K. that he still sees 
slab errors. I am trying to reproduce it... (I've got an Initio bridge 
which let the kernel panic before the patch.)
-- 
Stefan Richter
-=====-=-==- --=- =-==-
http://arcgraph.de/sr/



