From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Did anybody ever test the benchmark of 1394 ?
Message-ID: <20030108132249.A21129@morpheus>
References: <PDEJKPHHEKKNFMMLJABMAELLCAAA.yongyu.ee@polyu.edu.hk> <1042028118.1350.29.camel@Godzilla>
Mime-Version: 1.0
In-Reply-To: <1042028118.1350.29.camel@Godzilla>; from markknecht@attbi.com on Wed, Jan 08, 2003 at 04:15:17AM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  8 10:24:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeremy Yu <yongyu.ee@polyu.edu.hk>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Hi Jeremy, thanks for your interest...

> I found when the packet size exceed 4096, the init failed with 
> "raw1394_iso_recv_init: Cannot allocate memory",

Right, 4K is the max packet size (actually one page of memory, which
is 4096 bytes on most platforms)... If the standard allows larger
packets, I could implement it without too much trouble...

> if the packet size is between 1900 and 4096, there will be many
> packet drops.

There are several ways to reduce packet drops:

1) use a larger buffer (increase buf_packets parameter to iso_xmit_init())

2) increase irq_interval (which increases throughput at the expense of
latency)

3) try to make your packet handler as fast as possible (don't call
expensive functions like printf() inside the handler)

4) run your program at real-time priority (setscheduler(SCHED_FIFO))

5) lock all of your memory into RAM (mlockall())

Regards,
Dan



