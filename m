From: Christoph Hellwig <hch@infradead.org>
Subject: Re: Linux 2.4.21-pre2
Message-ID: <20021220145709.A501@infradead.org>
References: <Pine.LNX.4.50L.0212181721340.18764-100000@freak.distro.conectiva> <20021220144808.GF27658@fs.tum.de>
Mime-Version: 1.0
In-Reply-To: <20021220144808.GF27658@fs.tum.de>; from bunk@fs.tum.de on Fri, Dec 20, 2002 at 03:48:08PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 20 06:59:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@fs.tum.de>
Cc: Marcelo Tosatti <marcelo@conectiva.com.br>, Ben Collins <bcollins@debian.org>, lkml <linux-kernel@vger.kernel.org>, linux1394-devel@lists.sourceforge.net

On Fri, Dec 20, 2002 at 03:48:08PM +0100, Adrian Bunk wrote:
> On Wed, Dec 18, 2002 at 05:22:50PM -0200, Marcelo Tosatti wrote:
> 
> >...
> > Summary of changes from v2.4.21-pre1 to v2.4.21-pre2
> > ============================================
> >...
> > Ben Collins <bcollins@debian.org>:
> >   o Linux1394 Firewire
> >...
> 
> The changes to drivers/ieee1394/Makefile broke the compilation at least 
> when compiling the ieee1394 code statically into the kernel:

Just revert the drivers/ieee1394/Makefile changes, they're bogus.




