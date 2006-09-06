Date: Wed, 6 Sep 2006 02:10:10 +0200
From: Adrian Bunk <bunk@stusta.de>
Subject: Re: 2.6.18-rc5-mm1 + all hotfixes -- INFO: possible	recursive	locking
	detected
Message-ID: <20060906001010.GN9173@stusta.de>
References: <a44ae5cd0609051037k47d1ad7dsa8276dc0cec416bf@mail.gmail.com>
	<20060905111306.80398394.akpm@osdl.org>
	<44FDCEAD.5070905@s5r6.in-berlin.de>
	<1157490479.28193.0.camel@laptopd505.fenrus.org>
	<44FDF9BC.1000403@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <44FDF9BC.1000403@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@osdl.org>, Herbert Xu <herbert@gondor.apana.org.au>, LKML <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net, Arjan van de Ven <arjan@infradead.org>, Miles Lane <miles.lane@gmail.com>

On Wed, Sep 06, 2006 at 12:27:08AM +0200, Stefan Richter wrote:
> Arjan van de Ven wrote:
> > On Tue, 2006-09-05 at 21:23 +0200, Stefan Richter wrote:
> >> This information confuses me. These places are not supposed to be the
> >> ones where the locks were actually acquired, are they?
> > 
> > they should be yes
> > (but inlined functions get the name of the function they are inlined
> > into)
> 
> Was there function inlining performed? E.g. on those functions that are
> called from only one place?

If a static function has only one caller it gets inlined.

> Stefan Richter

cu
Adrian

-- 

       "Is there not promise of rain?" Ling Tan asked suddenly out
        of the darkness. There had been need of rain for many days.
       "Only a promise," Lao Er said.
                                       Pearl S. Buck - Dragon Seed




