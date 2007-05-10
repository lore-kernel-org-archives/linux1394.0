Date: Thu, 10 May 2007 18:38:50 +0100
From: Christoph Hellwig <hch@infradead.org>
Subject: Re: [git pull] New firewire stack (updated)
Message-ID: <20070510173850.GA31826@infradead.org>
References: <4637A29F.6070302@redhat.com>
	<tkrat.b635518ff171071d@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <tkrat.b635518ff171071d@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Gene Heskett <gene.heskett@gmail.com>, Bill Fink <billfink@mindspring.com>, Kristian H?gsberg <krh@redhat.com>, Sam Ravnborg <sam@ravnborg.org>, John Stoffel <john@stoffel.org>, linux-kernel@vger.kernel.org, Adrian Bunk <bunk@stusta.de>, Christoph Hellwig <hch@infradead.org>, Pekka Enberg <penberg@cs.helsinki.fi>, Jonathan Woithe <jwoithe@localhost>, Olaf Hering <olh@suse.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel@lists.sourceforge.net, Linus Torvalds <torvalds@linux-foundation.org>

On Thu, May 10, 2007 at 07:26:56PM +0200, Stefan Richter wrote:
> Linus, please pull from the juju branch at
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git juju
> 

ACK from me.  I still have some comments but none of them is a merge
blocker.

> What did _not_ change:
> 
>   - The drivers are still named fw-core, fw-ohci, fw-sbp2 (but they
>     feature conditional aliases sbp2 and ohci1394 now).  Adrian
>     suggested the prefix firewire- instead of fw-.
> 
>   - The drivers still live in drivers/firewire/, i.e. have not been put
>     into mainline's drivers/ieee1394/.

I don't quite like that.  Then again git handles renames pretty nicely
and I hope we'll just shift the new drivers in place when the old code
goes away completely to give people a seamless migration.




