From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH 1/11] Remove "select NET"
Message-ID: <20050201205435.GZ18202@conscoop.ottawa.on.ca>
References: <20050201192030.GN18202@conscoop.ottawa.on.ca> <20050201192726.GO18202@conscoop.ottawa.on.ca> <41FFE0D9.2080308@osdl.org>
Mime-Version: 1.0
In-Reply-To: <41FFE0D9.2080308@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 12:58:00 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Feb 01, 2005 at 12:04:41PM -0800, Randy.Dunlap wrote:

> NET is selected because the linux1394 core uses SKBs.

OK.  Should we add
select NET
or go with
depends on (PCI && NET) || BROKEN

I realize there are arguments for both approaches.  Anyone have an
opinion?

Jody

> If NET is not enabled, I get this:
> 
> drivers/built-in.o(.text+0x6335b): In function `hpsb_alloc_packet':
> : undefined reference to `alloc_skb'
> drivers/built-in.o(.text+0x63d1b): In function `hpsb_send_packet':
> : undefined reference to `skb_queue_tail'
> drivers/built-in.o(.text+0x64734): In function `abort_requests':
> : undefined reference to `skb_dequeue'
> drivers/built-in.o(.text+0x64826): In function `queue_packet_complete':
> : undefined reference to `skb_queue_tail'
> drivers/built-in.o(.text+0x6488c): In function `hpsbpkt_thread':
> : undefined reference to `skb_dequeue'
> drivers/built-in.o(.text+0x63416): In function `hpsb_free_packet':
> : undefined reference to `__kfree_skb'
> make: *** [.tmp_vmlinux1] Error 1
> 
> -- 
> ~Randy

-- 



