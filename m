Message-ID: <41FFEF08.5040301@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: Re: [PATCH 1/11] Remove "select NET"
References: <20050201192030.GN18202@conscoop.ottawa.on.ca> <20050201192726.GO18202@conscoop.ottawa.on.ca> <41FFE0D9.2080308@osdl.org> <20050201205435.GZ18202@conscoop.ottawa.on.ca>
In-Reply-To: <20050201205435.GZ18202@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb  1 13:28:58 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: linux1394-devel@lists.sourceforge.net

Jody McIntyre wrote:
> On Tue, Feb 01, 2005 at 12:04:41PM -0800, Randy.Dunlap wrote:
> 
> 
>>NET is selected because the linux1394 core uses SKBs.
> 
> 
> OK.  Should we add
> select NET
> or go with
> depends on (PCI && NET) || BROKEN
> 
> I realize there are arguments for both approaches.  Anyone have an
> opinion?
> 
> Jody

I prefer "select NET".  IOW, don't apply patch 1/11 at all.


>>If NET is not enabled, I get this:
>>
>>drivers/built-in.o(.text+0x6335b): In function `hpsb_alloc_packet':
>>: undefined reference to `alloc_skb'
>>drivers/built-in.o(.text+0x63d1b): In function `hpsb_send_packet':
>>: undefined reference to `skb_queue_tail'
>>drivers/built-in.o(.text+0x64734): In function `abort_requests':
>>: undefined reference to `skb_dequeue'
>>drivers/built-in.o(.text+0x64826): In function `queue_packet_complete':
>>: undefined reference to `skb_queue_tail'
>>drivers/built-in.o(.text+0x6488c): In function `hpsbpkt_thread':
>>: undefined reference to `skb_dequeue'
>>drivers/built-in.o(.text+0x63416): In function `hpsb_free_packet':
>>: undefined reference to `__kfree_skb'
>>make: *** [.tmp_vmlinux1] Error 1


-- 
~Randy



