Date: Mon, 2 May 2011 01:46:53 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Bug in recent ohci_set_config_rom implementations
Message-ID: <20110502014653.1a250191@stein>
In-Reply-To: <20110430151640.6f299d63@stein>
References: <CD6504A2-9028-40AD-B185-87D1C4974955@mhlabs.com>
	<20110430132424.02166e71@stein> <20110430151640.6f299d63@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On Apr 30 Stefan Richter wrote:
>   - That RAM buffer will also be used by the OHCI controller to refresh its
>     rom[0] and rom[2] cache when a bus reset happens.
> 
>   - With OHCI's ConfigROMmapNext shadow register and with the CPU treating
>     a Config ROM DMA buffer as "write before MMIO write to ConfigROMmap,
>     but not after", consistency of the the autonomous rom[0...4] region
>     and the physical DMA backed rom[0...255] region and --- as far as
>     other 1394 nodes can tell --- immutability of rom[0...255] within a
>     single bus generation are guaranteed.  In theory.

These two mechanisms are new features of OHCI 1.1 by the way.  OHCI 1.0
does not offer support of atomic Configuration ROM updates; there are
inevitably races during which remote requesters get to see inconsistent
Configuration ROM data.
-- 
Stefan Richter
-=====-==-== -=-= ---=-
http://arcgraph.de/sr/



