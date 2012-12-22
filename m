Message-ID: <50D54D36.4070908@gmail.com>
Date: Sat, 22 Dec 2012 07:03:34 +0100
From: Stephan Gatzka <stephan.gatzka@gmail.com>
MIME-Version: 1.0
Subject: Re: IPv6 over Firewire
References: <50D49659.1000101@gmail.com> <50D4A219.7080807@linux-ipv6.org>
	<50D4ACFA.6040901@gmail.com> <50D4BD2F.7060006@linux-ipv6.org>
	<20121222001230.3fe92bef@stein>
In-Reply-To: <20121222001230.3fe92bef@stein>
Reply-To: stephan.gatzka@gmail.com
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: YOSHIFUJI Hideaki <yoshfuji@linux-ipv6.org>, netdev@vger.kernel.org, linux1394-devel@lists.sourceforge.net


>
> Can't we increase dev->addr_len for RFC 3146 interfaces?
> Can't we add another dev->type besides ARPHRD_IEEE1394 (RFC 2734)?
>
> Is a single dev instance transporting both IPv4 and IPv6 or will there be
> separate instances for those?
>

Right now there is a single dev instance for both IPv4 and IPv6. Two 
instances means there will be two separate device, doesn't it?

Stephan



