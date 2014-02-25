Date: Tue, 25 Feb 2014 08:36:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: Fix reset/LPS timing for Agere/LSI cards
Message-ID: <20140225083633.5798c0ff@stein>
In-Reply-To: <20140225025115.40e029aa@stein>
References: <1393277903-4161-1-git-send-email-peter@hurleysoftware.com>
	<20140225021435.516c3d2f@stein>
	<530BF003.3060309@hurleysoftware.com>
	<20140225025115.40e029aa@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>, Peter Hurley <peter@hurleysoftware.com>

On Feb 25 Stefan Richter wrote:
> On Feb 24 Peter Hurley wrote:
> > On 02/24/2014 08:14 PM, Stefan Richter wrote:
> > > We are not supposed to keep IRQ handling off for up to half a second
> > > (vulgo: for ages).
> > 
> > I know.
> > 
> > Every controller I tested finished the loop in 0 iterations,
> > but admittedly that's a very small sample.
> > 
> > Are there really controllers that take even 10ms to complete a reset?
> 
> Maybe not in ohci_enable() (i.e. in pci_probe() and pci_resume()), but
> perhaps in pci_suspend() and pci_remove() if DMA units were busy.

PS,
I don't have hard data.
-- 
Stefan Richter
-=====-====- --=- ==--=
http://arcgraph.de/sr/



