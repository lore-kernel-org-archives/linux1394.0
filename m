Message-ID: <50F0003F.2030109@linux-ipv6.org>
Date: Fri, 11 Jan 2013 21:06:23 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: IPv6 over firewire
References: <50EF1AEB.1080704@gmail.com> <50EFE095.2040505@linux-ipv6.org>
In-Reply-To: <50EFE095.2040505@linux-ipv6.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

YOSHIFUJI Hideaki wrote:

> And, last but big issue is, well, packet inspection at
> driver level.  For example, you use ndisc_parse_options()
> and code depends on CONFIG_IPV6=y.
> 
> This is not the only issue; you will be accepting invalid messages
> at driver level, which is not good as well.
> 
> I think we can use netevent mechanism here.
> Example: drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c

Ah, hwaddr is not changed, so this can not help.  Sorry.

--yoshfuji



