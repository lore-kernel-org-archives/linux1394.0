From: Greg KH <greg@kroah.com>
Subject: Re: updated: [2.6 patch] ieee1394_core.c: remove unneeded EXPORT_SYMBOL's
Message-ID: <20041221171317.GC1459@kroah.com>
References: <20041220015320.GO21288@stusta.de> <41C694E0.8010609@informatik.uni-bremen.de> <20041220175156.GW21288@stusta.de> <20041221004237.GJ21288@stusta.de> <41C7E2D7.7040806@informatik.uni-bremen.de>
Mime-Version: 1.0
In-Reply-To: <41C7E2D7.7040806@informatik.uni-bremen.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec 21 09:15:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: Adrian Bunk <bunk@stusta.de>, bcollins@debian.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Tue, Dec 21, 2004 at 09:46:15AM +0100, Arne Caspari wrote:
> Adrian Bunk wrote:
> >On Mon, Dec 20, 2004 at 06:51:56PM +0100, Adrian Bunk wrote:
> >
> >>...
> >>After grepping through your CVS sources, it seems hpsb_read and 
> >>hpsb_write are the EXPORT_SYMBOLS affecting you?
> >>So keeping them should address your concerns?
> >>...
> 
> Adrian,
> 
> A stable API for the 2.6.x tree would address my concerns :-)

Please read Documentation/stable_api_nonesense.txt for details about why
that will never happen :)

thanks,

greg k-h



