Date: Wed, 08 Dec 2010 10:10:35 -0800 (PST)
Message-Id: <20101208.101035.226775926.davem@davemloft.net>
Subject: Re: [PATCH] net: RCU conversion of dev_getbyhwaddr() and arp_ioctl()
From: David Miller <davem@davemloft.net>
In-Reply-To: <1291831654.2883.66.camel@edumazet-laptop>
References: <1291548233.2806.212.camel@edumazet-laptop>
	<20101208.100528.193703457.davem@davemloft.net>
	<1291831654.2883.66.camel@edumazet-laptop>
Mime-Version: 1.0
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: eric.dumazet@gmail.com
Cc: netdev@vger.kernel.org, jmorris@namei.org, stefanr@s5r6.in-berlin.de, kuznet@ms2.inr.ac.ru, linux1394-devel@lists.sourceforge.net, kaber@trash.net

From: Eric Dumazet <eric.dumazet@gmail.com>
Date: Wed, 08 Dec 2010 19:07:34 +0100

> Le mercredi 08 d=E9cembre 2010 =E0 10:05 -0800, David Miller a =E9crit :
>> From: Eric Dumazet <eric.dumazet@gmail.com>
>> Date: Sun, 05 Dec 2010 12:23:53 +0100
>>=20
>> > [PATCH] net: RCU conversion of dev_getbyhwaddr() and arp_ioctl()
>> >=20
>> > dev_getbyhwaddr() was called under RTNL.
>> >=20
>> > Rename it to dev_getbyhwaddr_rcu() and change all its caller to now use
>> > RCU locking instead of RTNL.
>> >=20
>> > Change arp_ioctl() to use RCU instead of RTNL locking.
>> >=20
>> > Note: this fix a dev refcount bug in llc
>> >=20
>> > Signed-off-by: Eric Dumazet <eric.dumazet@gmail.com>
>>=20
>> Applied, thanks Eric.
>=20
> Hmm, dont you want I resubmit it after the "llc: fix a device refcount
> imbalance" patch pulled from net-2.6 ?
>=20
> Sorry for the mess...

I know about the conflict and will resolve it when I do a merge in
the next hour or so.

Don't worry about this.



