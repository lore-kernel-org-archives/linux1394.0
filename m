Message-ID: <42C0F921.7080706@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net,
        linuxppc64-dev@lists.linuxppc.org
MIME-Version: 1.0
Subject: Re: 1394 nasties on pmac G5
References: <20050623213756.67398328.akpm@osdl.org>	<20050624155310.GA10499@phunnypharm.org> <20050627231425.155ed149.akpm@osdl.org>
In-Reply-To: <20050627231425.155ed149.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 28 00:17:21 2005
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, linuxppc64-dev@lists.linuxppc.org
Cc: Andrew Morton <akpm@osdl.org>

Andrew Morton wrote:
> I'm still seeing this though:
> 
> PCI: Enabling device: (0001:03:0e.0), cmd 2
> ohci1394: fw-host0: Unexpected PCI resource length of 1000!

It is nothing to worry about, except if you did not get this in older 
versions.

The 1000 above is actually a 0x1000. The OHCI spec reserves a 2048 bytes 
address space for standard registers (length = 0x800). Some controllers 
take up a bigger space, perhaps for vendor specific registers we do not 
care about.
-- 
Stefan Richter
-=====-=-=-= -==- ===--
http://arcgraph.de/sr/



