Message-ID: <42BC42EA.5080100@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net,
        linuxppc64-dev@lists.linuxppc.org
MIME-Version: 1.0
Subject: Re: 1394 nasties on pmac G5
References: <20050623213756.67398328.akpm@osdl.org>
In-Reply-To: <20050623213756.67398328.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 24 10:31:39 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Andrew Morton <akpm@osdl.org>, linuxppc64-dev@lists.linuxppc.org

Andrew Morton wrote:
...
> ieee1394: impossible ack_complete from node 65535 (tcode 4)
> ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
> ohci1394: fw-host0: SelfID is inconsistent [0x7e8033a1/0x7e8033a1]
[repeated]
> It's with Linus's tree as-per a few hours from now.  I don't recall seeing
> that before.  Is it unexpected?

I had a look at the changes to drivers/ieee1394/ in patch-2.6.12-git6 
and did not spot anything that seems related. drivers/pci/ looks 
harmless too. Although I did not test that kernel and don't have a ppc64 
machine, I suggest you check interrupt related changes in arch/ppc64/ 
first. (Also make sure the hardware is still OK.)
-- 
Stefan Richter
-=====-=-=-= -==- ==---
http://arcgraph.de/sr/



