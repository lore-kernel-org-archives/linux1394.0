Message-ID: <511A9BFC.9010907@gmail.com>
Date: Tue, 12 Feb 2013 20:46:04 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: [net-next (TAKE 2) 0/4] IPv6 over Firewire
References: <5117620A.4050005@linux-ipv6.org> <51177689.4070904@gmail.com>
	<51177B15.3030405@linux-ipv6.org> <51179714.6010706@gmail.com>
	<5117B73C.10600@linux-ipv6.org> <5118C8B3.7080803@gmail.com>
	<5118EE78.5000508@linux-ipv6.org>
In-Reply-To: <5118EE78.5000508@linux-ipv6.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, davem@davemloft.net


> Have you tried after skb->ip_summed = CHECKSUM_NONE change?
> 
> --yoshfuji

No, I' don't think so.

Nevertheless, there is some hope that I can try out your patch set
during this week and find some insight why IPv6 does not work with MacOS X.

Regards,

Stephan



