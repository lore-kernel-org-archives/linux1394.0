Date: Wed, 08 Dec 2010 09:59:20 -0800 (PST)
Message-Id: <20101208.095920.229730656.davem@davemloft.net>
Subject: Re: [PATCH net-2.6] llc: fix a device refcount imbalance
From: David Miller <davem@davemloft.net>
In-Reply-To: <1291550606.2806.237.camel@edumazet-laptop>
References: <1291537161.2806.109.camel@edumazet-laptop>
	<1291548233.2806.212.camel@edumazet-laptop>
	<1291550606.2806.237.camel@edumazet-laptop>
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: eric.dumazet@gmail.com
Cc: netdev@vger.kernel.org, jmorris@namei.org, stable@kernel.org, opurdila@ixiacom.com, stefanr@s5r6.in-berlin.de, kuznet@ms2.inr.ac.ru, linux1394-devel@lists.sourceforge.net, kaber@trash.net

From: Eric Dumazet <eric.dumazet@gmail.com>
Date: Sun, 05 Dec 2010 13:03:26 +0100

> [PATCH net-2.6] llc: fix a device refcount imbalance
> 
> commit abf9d537fea225 (llc: add support for SO_BINDTODEVICE) added one
> refcount imbalance in llc_ui_bind(), because dev_getbyhwaddr() doesnt
> take a reference on device, while dev_get_by_index() does.
> 
> Fix this using RCU locking. And since an RCU conversion will be done for
> 2.6.38 for dev_getbyhwaddr(), put the rcu_read_lock/unlock exactly at
> their final place.
> 
> Signed-off-by: Eric Dumazet <eric.dumazet@gmail.com>

Applied and queued up for -stable.



