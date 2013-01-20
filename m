Message-ID: <50FC6068.3020302@gmail.com>
Date: Sun, 20 Jan 2013 22:23:52 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: [RFC:] struct net_device_ops: Add function pointer to fill device
	specific ndisc information
References: <50FC2EE4.3080705@gmail.com> <50FC3BB1.4070005@linux-ipv6.org>
In-Reply-To: <50FC3BB1.4070005@linux-ipv6.org>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>
Cc: netdev <netdev@vger.kernel.org>, linux1394-devel@lists.sourceforge.net, David Miller <davem@davemloft.net>

On 01/20/2013 07:47 PM, YOSHIFUJI Hideaki wrote:

> My current position is to change "mac address" to
>
> struct fwnet_hwaddr {
> 	u8	guid[8];
> 	u8	max_rec;
> 	u8	sspd;
> 	u8	fifo[6];
> };
>

That is something I'm not really convinced of. As Stefan Richter pointed 
out clearly, the fifo address might be different between IPv4 and IPv6 
communication.

Stephan



