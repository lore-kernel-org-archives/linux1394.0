Date: Mon, 23 Jul 2007 08:37:41 +0200
From: Manuel Lauss <mano@roarinelk.homelinux.net>
Subject: Re: [BUG] firewire: mass-storage i/o-problems
Message-ID: <20070723063741.GA32240@roarinelk.homelinux.net>
References: <200707222332.12270.andreas.messer@stud-mail.uni-wuerzburg.de>
	<46A3E973.6090701@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <46A3E973.6090701@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Andreas Messer <andreas.messer@stud-mail.uni-wuerzburg.de>, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Hello,

On Mon, Jul 23, 2007 at 01:34:11AM +0200, Stefan Richter wrote:

<massive bugreport snipped>

> > Software:
> > Kernel Vanilla 2.6.22, gcc 4.1.2. 
> > 
> > On another PC same problem, but replugging one or two times get the thing 
> > working. 
> 
> Which controller does this other PC have?

I too experience these bugs with the new fw stack; this time with a TI
OHCI-1394a combo chip in 2 different laptops and a Via 1394 pci addon card.
The target is a an external hd enclosure with an Oxford Semi chip.

Thanks,
	Manuel Lauss



