Date: Mon, 2 Jul 2007 21:02:54 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [PATCH 0/3] fw-sbp2 DMA mapping fixes
In-Reply-To: <46893D66.1090001@s5r6.in-berlin.de>
Message-ID: <tkrat.baf05b9df4958a6a@s5r6.in-berlin.de>
References: <tkrat.11d404574f2001db@s5r6.in-berlin.de> 
	<tkrat.d38eecdf453c8f84@s5r6.in-berlin.de> 
	<tkrat.87247da8690c22ca@s5r6.in-berlin.de> 
	<tkrat.51eb2a48e3ce9160@s5r6.in-berlin.de> 
	<tkrat.7a0fa2c90cfa2e24@s5r6.in-berlin.de> 
	<tkrat.76d1f7df2f7be3a5@s5r6.in-berlin.de> 
	<tkrat.c9f96a72ece6dd9d@s5r6.in-berlin.de>
	<59ad55d30707020940p14f6c7f9mcff6ce6440951a6f@mail.gmail.com>
	<46893D66.1090001@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?iso-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>

I wrote:
> For the meantime I will post a tiny patch which corrects the mentioned
> dma_unmap_single bug.

There is more than that.  Follow-ups:

1/3 firewire: fw-sbp2: fix DMA mapping of S/G tables
2/3 firewire: fw-sbp2: fix DMA mapping of command ORBs
3/3 firewire: fw-sbp2: fix DMA mapping of management ORBs
-- 
Stefan Richter
-=====-=-=== -=== ---=-
http://arcgraph.de/sr/




