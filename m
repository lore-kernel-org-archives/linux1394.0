Subject: Re: libiec61883 interface change committed
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040715132341.23b61256.hvilleneuve@cvds.com>
References: <1089862917.28844.11.camel@localhost.localdomain>
	 <20040715132341.23b61256.hvilleneuve@cvds.com>
Message-Id: <1089942568.6686.4.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 15 18:50:14 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hvilleneuve@cvds.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-07-15 at 13:23, Hugo Villeneuve wrote:
> > I just noticed on this new system that dv transmission with rawiso is
> > not working at all regardless of libiec61883 rev. I even have this old
> > utility Dan Maas wrote shortly after he made rawiso, and it does not
> > work either. Weird, and disturbing :( Funny thing is.. mpeg-2
> > transmission is working fine. I tried different versions of libraw1394
> > and kernels 2.4 and 2.6 too. This is going to be fun to debug.
> > 
> 
> I don't know if it helps, but for me isochronous transmission is
> broken if I'm using a Belkin OHCI card with an Agere chipset,

No, it is definitely a rawiso bug. mpeg transmission in libiec61883
works as well as does dv1394 module for dv. Just rawiso is broken on DV
for me. 





