Message-ID: <41FFE0D9.2080308@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: Re: [PATCH 1/11] Remove "select NET"
References: <20050201192030.GN18202@conscoop.ottawa.on.ca> <20050201192726.GO18202@conscoop.ottawa.on.ca>
In-Reply-To: <20050201192726.GO18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 12:28:31 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> "select NET" was added at r1235 as part of a merge with Linus's bitkeeper,
> apparently in error.
> 
> Signed-off-by: Jody McIntyre <scjody@modernduck.com>
> 
> Index: ieee1394/Kconfig
> ===================================================================
> --- ieee1394.orig/Kconfig	2004-12-16 12:19:56.000000000 -0500
> +++ ieee1394/Kconfig	2005-01-31 11:04:50.000000000 -0500
> @@ -5,7 +5,6 @@ menu "IEEE 1394 (FireWire) support"
>  config IEEE1394
>  	tristate "IEEE 1394 (FireWire) support"
>  	depends on PCI || BROKEN
> -	select NET
>  	help
>  	  IEEE 1394 describes a high performance serial bus, which is also
>  	  known as FireWire(tm) or i.Link(tm) and is used for connecting all

NET is selected because the linux1394 core uses SKBs.
If NET is not enabled, I get this:

drivers/built-in.o(.text+0x6335b): In function `hpsb_alloc_packet':
: undefined reference to `alloc_skb'
drivers/built-in.o(.text+0x63d1b): In function `hpsb_send_packet':
: undefined reference to `skb_queue_tail'
drivers/built-in.o(.text+0x64734): In function `abort_requests':
: undefined reference to `skb_dequeue'
drivers/built-in.o(.text+0x64826): In function `queue_packet_complete':
: undefined reference to `skb_queue_tail'
drivers/built-in.o(.text+0x6488c): In function `hpsbpkt_thread':
: undefined reference to `skb_dequeue'
drivers/built-in.o(.text+0x63416): In function `hpsb_free_packet':
: undefined reference to `__kfree_skb'
make: *** [.tmp_vmlinux1] Error 1

-- 
~Randy



