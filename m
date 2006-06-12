Date: Mon, 12 Jun 2006 16:41:22 +1000
Subject: Re: 2.6.17-rc5-mm3-lockdep -
Message-ID: <20060612064122.GA1101@gondor.apana.org.au>
References: <200606060250.k562oCrA004583@turing-police.cc.vt.edu>
	<44852819.2080503@gmail.com> <4485798B.4030007@s5r6.in-berlin.de>
	<4485AFB9.3040005@s5r6.in-berlin.de>
	<20060607071208.GA1951@gondor.apana.org.au>
	<20060612063807.GA23939@elte.hu>
Mime-Version: 1.0
In-Reply-To: <20060612063807.GA23939@elte.hu>
From: Herbert Xu <herbert@gondor.apana.org.au>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ingo Molnar <mingo@elte.hu>
Cc: Andrew Morton <akpm@osdl.org>, linux1394-devel@lists.sourceforge.net, Valdis.Kletnieks@vt.edu, Jiri Slaby <jirislaby@gmail.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, mingo@redhat.com, Stefan Richter <stefanr@s5r6.in-berlin.de>, "David S. Miller" <davem@davemloft.net>, arjan@infradead.org

On Mon, Jun 12, 2006 at 08:38:07AM +0200, Ingo Molnar wrote:
> 
> yeah. I'll investigate - it's quite likely that sk_receive_queue.lock 
> will have to get per-address family locking rules - right?

Yes that's the issue.

> Maybe it's enough to introduce a separate key for AF_UNIX alone (and 
> still having all other protocols share the locking rules for 
> sk_receive_queue.lock) , by reinitializing its spinlock after 
> sock_init_data()?

This could work.  AF_UNIX is probably the only family that does not
interact with hardware.

Cheers,
-- 
Visit Openswan at http://www.openswan.org/
Email: Herbert Xu ~{PmV>HI~} <herbert@gondor.apana.org.au>
Home Page: http://gondor.apana.org.au/~herbert/
PGP Key: http://gondor.apana.org.au/~herbert/pubkey.txt



