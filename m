Subject: RE: 1394.1 Bridge using Linux
From: Mark Knecht <markknecht@comcast.net>
In-Reply-To: <1079076986.2549.6.camel@HI041570.hi.de.bosch.com>
References: <1079076986.2549.6.camel@HI041570.hi.de.bosch.com>
Message-Id: <1079111599.1727.32.camel@marksmusic.myvnc.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Mar 12 09:33:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

On Thu, 2004-03-11 at 23:36, Danilo Reinhardt wrote:
> Hi,
> 
> >The 1394 OHCI cards does not support snoop mode.
> > But the 1394 PCILynx cards from TI has support for snooping.
> > The PCILynx driver that comes with the linux 1394 stack does not have
> > snooping support.
> 
> i've read your discussion in 2003 or 2002 about this topic. I know TI's
> PCILynx cards support a snoop mode. But as far as I know these cards
> support 1394a only. But my research about bridges need 1394b.
> 
> There are chipsets with snoop and 1394b out there?
> 
> And does anybody knows if these lynx cards answer to "snopped" packets?
> Maybe i has to leave some packets addressed to the bridge unanswered...
> and if the cards answer by its own it isnt possible to act like defined
> in 1394.1 draft.
> 

Hi,
   I was part of the 1394.1 working group that wrote the spec.

   As stated, OHCI won't support the ACK responses you need for off-bus
Astnc packets. Neither will PCI Lynx to the best of my knowledge.

   1394.1 bridges do not require 1394b. They will work in pure 1394a
environments also.

   Unfortunately *none* of the 1394a cards I know about on the market
will support 1394.1 at all. 1394.1 requires new bits in some of the
hardware generated Phy packets, which therefore requires new Phy chips.
While there are some new Phys out there that do support 1394.1, TBMOMK
none of them are on retail cards. Even if they were, you'd have to have
jumpers or programming options to enable these features, and none of
that is in the Linux stack today AFAIK.

HTH,
Mark




