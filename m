Subject: RE: 1394.1 Bridge using Linux
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Message-Id: <1079076986.2549.6.camel@HI041570.hi.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Mar 11 23:56:07 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

>The 1394 OHCI cards does not support snoop mode.
> But the 1394 PCILynx cards from TI has support for snooping.
> The PCILynx driver that comes with the linux 1394 stack does not have
> snooping support.

i've read your discussion in 2003 or 2002 about this topic. I know TI's
PCILynx cards support a snoop mode. But as far as I know these cards
support 1394a only. But my research about bridges need 1394b.

There are chipsets with snoop and 1394b out there?

And does anybody knows if these lynx cards answer to "snopped" packets?
Maybe i has to leave some packets addressed to the bridge unanswered...
and if the cards answer by its own it isnt possible to act like defined
in 1394.1 draft.





