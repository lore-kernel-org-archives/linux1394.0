From: Ivan Kokshaysky <ink@jurassic.park.msu.ru>
Subject: Re: new PCI quirk for Toshiba Satellite?
Message-ID: <20051025010901.B1661@jurassic.park.msu.ru>
References: <20051015185502.GA9940@plato.virtuousgeek.org> <200510211138.57847.jbarnes@virtuousgeek.org> <43594BD3.9070103@s5r6.in-berlin.de> <200510241045.08494.jbarnes@virtuousgeek.org> <435D2612.5070701@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <435D2612.5070701@s5r6.in-berlin.de>; from stefanr@s5r6.in-berlin.de on Mon, Oct 24, 2005 at 08:21:06PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 24 14:10:27 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, linux-pci@atrey.karlin.mff.cuni.cz, Jesse Barnes <jbarnes@virtuousgeek.org>, bcollins@debian.org, Greg KH <greg@kroah.com>, scjody@steamballoon.com, gregkh@suse.de

On Mon, Oct 24, 2005 at 08:21:06PM +0200, Stefan Richter wrote:
> Once the workaround is in pci/quirks.c, a single #ifdef would suffice
> (if it is still of any benefit there).

Such an obviously i386-specific quirk should go into
arch/i386/pci/fixup.c.

Ivan.



