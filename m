Date: Sun, 11 Jun 2006 23:50:05 -0700 (PDT)
Message-Id: <20060611.235005.51843280.davem@davemloft.net>
Subject: Re: 2.6.17-rc5-mm3-lockdep -
From: David Miller <davem@davemloft.net>
In-Reply-To: <20060612063807.GA23939@elte.hu>
References: <4485AFB9.3040005@s5r6.in-berlin.de>
	<20060607071208.GA1951@gondor.apana.org.au>
	<20060612063807.GA23939@elte.hu>
Mime-Version: 1.0
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: mingo@elte.hu
Cc: akpm@osdl.org, Valdis.Kletnieks@vt.edu, herbert@gondor.apana.org.au, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, stefanr@s5r6.in-berlin.de, jirislaby@gmail.com, linux1394-devel@lists.sourceforge.net, mingo@redhat.com, arjan@infradead.org

From: Ingo Molnar <mingo@elte.hu>
Date: Mon, 12 Jun 2006 08:38:07 +0200

> yeah. I'll investigate - it's quite likely that sk_receive_queue.lock 
> will have to get per-address family locking rules - right?

That's right.

> Maybe it's enough to introduce a separate key for AF_UNIX alone (and 
> still having all other protocols share the locking rules for 
> sk_receive_queue.lock) , by reinitializing its spinlock after 
> sock_init_data()?

AF_NETLINK and/or AF_PACKET might be in a similar situation
as AF_UNIX.



