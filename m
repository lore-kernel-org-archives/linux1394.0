Date: Sat, 12 Jan 2013 16:01:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [RFC PATCH 4/6] firewire net: Export peerinfo handlers.
Message-ID: <20130112160128.3872495c@stein>
In-Reply-To: <50F1716A.90401@linux-ipv6.org>
References: <50F1716A.90401@linux-ipv6.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net

On Jan 12 YOSHIFUJI Hideaki wrote:
[...]
> --- a/drivers/firewire/net.c
> +++ b/drivers/firewire/net.c
[...]
> +EXPORT_SYMBOL(fwnet_update_peerinfo);
[...]
> +EXPORT_SYMBOL(fwnet_fill_peerinfo);

I disagree.  drivers/firewire/net.c is no place for EXPORTs.
-- 
Stefan Richter
-=====-===-= ---= -==--
http://arcgraph.de/sr/



