From: Greg KH <greg@kroah.com>
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041221171547.GD1459@kroah.com>
References: <20041220015320.GO21288@stusta.de> <41C694E0.8010609@informatik.uni-bremen.de> <20041220143901.GD457@phunnypharm.org> <1103555716.29968.27.camel@localhost.localdomain> <20041220154638.GE457@phunnypharm.org> <1103573716.31512.10.camel@localhost.localdomain> <41C7DFE9.5070604@informatik.uni-bremen.de> <20041221120012.GC5217@stusta.de> <41C81BF4.9070602@datafloater.de>
Mime-Version: 1.0
In-Reply-To: <41C81BF4.9070602@datafloater.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 21 09:18:00 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arne@datafloater.de>
Cc: Adrian Bunk <bunk@stusta.de>, Arne Caspari <arnem@informatik.uni-bremen.de>, Alan Cox <alan@localhost>, Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

On Tue, Dec 21, 2004 at 01:49:56PM +0100, Arne Caspari wrote:
> 
> To make a long decision short:
> 
> There is no stable kernel API that an external developer can rely on?

That is correct.  Please see Documentation/stable_api_nonsense.txt for
details as to why this is so.

> And this is by intent: The only way for a vendor to write a driver for 
> Linux is to submit it to the kernel tree?

That's the best way.  See the above mentioned file for details as to why
it is a benifit for you to submit it to the tree.

thanks,

greg k-h



