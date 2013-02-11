Message-ID: <5118EE78.5000508@linux-ipv6.org>
Date: Mon, 11 Feb 2013 22:13:28 +0900
From: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
MIME-Version: 1.0
Subject: Re: [net-next (TAKE 2) 0/4] IPv6 over Firewire
References: <5117620A.4050005@linux-ipv6.org> <51177689.4070904@gmail.com>
	<51177B15.3030405@linux-ipv6.org> <51179714.6010706@gmail.com>
	<5117B73C.10600@linux-ipv6.org> <5118C8B3.7080803@gmail.com>
In-Reply-To: <5118C8B3.7080803@gmail.com>
Content-Type: text/plain; charset=ISO-2022-JP
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net, stefanr@s5r6.in-berlin.de, davem@davemloft.net

Stephan Gatzka wrote:
> Hi!
> 
>> Can I have you code?
> I meant the test patch I sent to the 1394 mailing list:
> 
> http://article.gmane.org/gmane.linux.kernel.firewire.devel/15900

Have you tried after skb->ip_summed = CHECKSUM_NONE change?

--yoshfuji



