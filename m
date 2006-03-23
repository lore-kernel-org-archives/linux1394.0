From: Jean-Baptiste MUR <jeanbaptiste@maunakeatech.com>
Subject: Re: Patch proposal ("cycle too long" problem)
References: <200603131929.06692.jeanbaptiste@maunakeatech.com> <200603171436.28772.jeanbaptiste@maunakeatech.com> <441B3553.70604@s5r6.in-berlin.de>
In-Reply-To: <441B3553.70604@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200603231036.22283.jeanbaptiste@maunakeatech.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 23 01:37:01 2006
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday 17 March 2006 23:16, Stefan Richter wrote:
> Jean-Baptiste Mur wrote:
> > I have made more tests and no there's no bus reset before this event. 
> > Moreover, I have only one device on the bus which sends 2240 bytes long 
> > isochronous packets (+12 bytes for header and CRCs). This means that only 
> > about 45 us of the 100 us allowed time slice are used at 400 MHz.
> 
> How frequently does the cycle too long interrupt occur?

It's not regular. Sometimes I can have 3 or more interrupts in less than 2 minutes. 
And other times, I could have none during half one hour. Perhaps it's my firewire 
peripheral (the microscope) which is faulty : it's more like a "prototype" than a market 
product.

Jean-Baptiste MUR



