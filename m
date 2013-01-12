Date: Sat, 12 Jan 2013 15:43:25 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: IPv6 over firewire
Message-ID: <20130112154325.14e054f4@stein>
In-Reply-To: <50F155CE.7090102@linux-ipv6.org>
References: <50EF1AEB.1080704@gmail.com> <20130110210912.09c62d38@stein>
	<50F10E94.9090302@gmail.com> <50F155CE.7090102@linux-ipv6.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: linux1394-devel@lists.sourceforge.net

On Jan 12 YOSHIFUJI Hideaki wrote:
> I think we can export gwnet_update_peerinfo() in driver/firewire/net.c
> and it can also be used from arp as well.

If you mean that some of the RFC 3146 NDISC parts (and maybe some of the
RFC 2734 ARP parts as well) should be implemented in the networking or IP
networking core and (if needed) EXPORTed from there, then this is of
course fine by me as long as these do not access objects like struct
fw_card or struct fwnet_device.
-- 
Stefan Richter
-=====-===-= ---= -==--
http://arcgraph.de/sr/



