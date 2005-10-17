From: Jesse Barnes <jbarnes@virtuousgeek.org>
Subject: Re: ohci1394 unhandled interrupts bug in 2.6.14-rc2
References: <20051015185502.GA9940@plato.virtuousgeek.org> <20051017024219.08662190.akpm@osdl.org> <4353770F.3010605@s5r6.in-berlin.de>
In-Reply-To: <4353770F.3010605@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200510170930.33530.jbarnes@virtuousgeek.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 17 09:32:38 2005
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org, Andrew Morton <akpm@osdl.org>, rob@janerob.com

On Monday, October 17, 2005 3:03 am, Stefan Richter wrote:
> Andrew Morton wrote:
> > Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> >>Of course we don't have a complete picture of which models are
> >> affected though.
> >
> > I suppose we could do both.  As people are found who need the module
> > parameter, we grab their DMI strings and add them to the table?
>
> Jesse, what DMI_PRODUCT_NAME matches your laptop?

I'll have to check when I get home, is the relevant info from the "System 
Information" section of the dmidecode output?

Jesse



