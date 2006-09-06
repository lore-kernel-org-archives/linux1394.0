Date: Wed, 6 Sep 2006 15:35:20 -0700
From: Greg KH <gregkh@suse.de>
Subject: Re: 2.6.18-rc5-mm1 + all hotfixes -- INFO: possible recursive	locking
	detected
Message-ID: <20060906223520.GA9658@suse.de>
References: <a44ae5cd0609051037k47d1ad7dsa8276dc0cec416bf@mail.gmail.com>
	<20060905111306.80398394.akpm@osdl.org>
	<44FDCEAD.5070905@s5r6.in-berlin.de>
	<44FE751E.4030505@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <44FE751E.4030505@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andrew Morton <akpm@osdl.org>, Ben Collins <bcollins@ubuntu.com>, Herbert Xu <herbert@gondor.apana.org.au>, LKML <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net, Miles Lane <miles.lane@gmail.com>

On Wed, Sep 06, 2006 at 09:13:34AM +0200, Stefan Richter wrote:
> Do class->subsys.rwsem, bus->subsys.rwsem, and bus_type.subsys.rwsem
> point to identical or different lock instances?

class->subsys.rwsem is different from the others.  bus->subsys.rwsem and
bus_type.subsys.rwsem are probably the same thing (depending on what
that bus-> pointer is to.)

> Either way, could it hurt to convert nodemgr to uniformly use
> ieee1394_bus_type.subsys.rwsem all over the place?

Probably a good idea.

thanks,

greg k-h



