From: Greg KH <greg@kroah.com>
Subject: Re: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041221185801.GA8784@kroah.com>
References: <41C694E0.8010609@informatik.uni-bremen.de> <20041220143901.GD457@phunnypharm.org> <1103555716.29968.27.camel@localhost.localdomain> <20041220154638.GE457@phunnypharm.org> <1103573716.31512.10.camel@localhost.localdomain> <41C7DFE9.5070604@informatik.uni-bremen.de> <20041221120012.GC5217@stusta.de> <41C81BF4.9070602@datafloater.de> <20041221171547.GD1459@kroah.com> <41C87099.9040108@datafloater.de>
Mime-Version: 1.0
In-Reply-To: <41C87099.9040108@datafloater.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 21 10:59:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arne@datafloater.de>
Cc: Arne Caspari <arnem@informatik.uni-bremen.de>, linux1394-devel@lists.sourceforge.net, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>

On Tue, Dec 21, 2004 at 07:51:05PM +0100, Arne Caspari wrote:
> Greg KH schrieb:
> >On Tue, Dec 21, 2004 at 01:49:56PM +0100, Arne Caspari wrote:
> >>To make a long decision short:
> >>
> >>There is no stable kernel API that an external developer can rely on?
> >
> >That is correct.  Please see Documentation/stable_api_nonsense.txt for
> >details as to why this is so.
> 
> There is no such file in the 2.6.9 release :-(

It's in 2.6.10-rc3, and available online at:
	http://www.kroah.com/log/linux/stable_api_nonsense.html

thanks,

greg k-h



