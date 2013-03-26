Date: Tue, 26 Mar 2013 12:32:59 -0400 (EDT)
Message-Id: <20130326.123259.353351738581905875.davem@davemloft.net>
Subject: Re: [PATCH net-next (TAKE 4) 0/6] IPv6 over Firewire
From: David Miller <davem@davemloft.net>
In-Reply-To: <51509696.6060600@linux-ipv6.org>
References: <51509696.6060600@linux-ipv6.org>
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: yoshfuji@linux-ipv6.org
Cc: netdev@vger.kernel.org, stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Date: Tue, 26 Mar 2013 03:25:26 +0900

> This is take 4 of supporting IPv6 over Firewire (IEEE 1394) based on
> RFC3146.
> 
> Take 3->4:
> - Fix receiving 1394 ARP, which comes without arp$tha.
> - Remove rfc3146 unit directory on module exit.
> - other minor clean-ups - minimize diffs.

Series applied, thanks.



