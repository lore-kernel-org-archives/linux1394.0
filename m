Message-ID: <50EFE095.2040505@linux-ipv6.org>
Date: Fri, 11 Jan 2013 18:51:17 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: IPv6 over firewire
References: <50EF1AEB.1080704@gmail.com>
In-Reply-To: <50EF1AEB.1080704@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de

Stephan Gatzka wrote:
> Meanwhile I got access to a MacOS X Snow Leopard system and I was able to test my implementation against it. I experienced not problems and now I'm confident that the implementation is good and stable.
> 
> The next step for me is o chop the big patch into digestible chunks. Because I made some more changes in the ndisc code I would post the new patch set both here and to the netdev mailing list. I also think that it easier to apply the whole stuff to the net git repository and not to the linux1394 repository.
> 
> I will do that during the next week if nobody raises the hand against it.

Some comments:

+/* This struct describes the source/target link layer option (without
+ * option header) for IPv6 over firewire (RFC3146)
+ */
+struct rfc3146_ll_addr_option {
+	__be64 node_uniq_id;
+	u8 max_rec;
+	u8 sspd;
+	__be32 fifo_hi;
+	__be16 fifo_lo;
+} __packed;

how about:

struct nd_opt_ieee1394_lladdr {
    __be64 node_uniq_id;
    u8 max_rec;
    u8 sspd;
    __be16 fifo_hi;
    __be32 fifo_lo;
};

then you can do:
    llao->fifo_hi = htons(fw_dev->local_fifo >> 32);
    llao->fifo_lo = htonl((__u32)fw_dev->local_fifo);

Since ND options are aligned, we don't need to use put_unaligned_beXX() here.

I think we need to check outgoing multicast packet, no?
I think we should patch addrconf.c as well.


And, last but big issue is, well, packet inspection at
driver level.  For example, you use ndisc_parse_options()
and code depends on CONFIG_IPV6=y.

This is not the only issue; you will be accepting invalid messages
at driver level, which is not good as well.

I think we can use netevent mechanism here.
Example: drivers/net/ethernet/chelsio/cxgb4/cxgb4_main.c

Regards,

P.S. you might want to see my tentative changes at

http://gitweb.linux-ipv6.org/gitweb/gitweb.cgi?p=gitroot/yoshfuji/linux-2.6-dev.git;a=shortlog;h=refs/heads/v3.7-ndisc-ieee1394
http://gitweb.linux-ipv6.org/gitweb/gitweb.cgi?p=gitroot/yoshfuji/linux-2.6-dev.git;a=shortlog;h=refs/heads/v3.7%2Bnet-next%2Bndisc

--yoshfuji



