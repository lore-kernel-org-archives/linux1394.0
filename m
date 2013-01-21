Date: Sun, 20 Jan 2013 23:16:30 -0500 (EST)
Message-Id: <20130120.231630.1756371720847819355.davem@davemloft.net>
Subject: Re: [PATCH] firewire net: Ensure checksumming in upper layer.
From: David Miller <davem@davemloft.net>
In-Reply-To: <50FBA02C.9030203@linux-ipv6.org>
References: <50FBA02C.9030203@linux-ipv6.org>
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: yoshfuji@linux-ipv6.org
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Date: Sun, 20 Jan 2013 16:43:40 +0900

> It is wrong to set skb->ip_summed to CHECKSUM_UNNECESSARY unless
> the device has already checked it.
> 
> Signed-off-by: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>

Applied.



