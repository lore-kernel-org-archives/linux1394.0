From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: isochronous bandwith
Message-ID: <20030501171241.A10947@morpheus>
References: <XFMail.20030501145736.balazs.konya@quark.lu.se> <3EB159F6.3010409@gmx.de>
Mime-Version: 1.0
In-Reply-To: <3EB159F6.3010409@gmx.de>; from maZZoo@gmx.de on Thu, May 01, 2003 at 07:31:34PM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 14:13:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Wenzel <maZZoo@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

* Matthias Wenzel (maZZoo@gmx.de) wrote:
> Could anyone confirm whether it is possible to transmit the full 400 
> Mbps in isochronous transfer mode.

With the new rawiso API you can easily max out the OHCI card. (the old
video1394 API can probably do this too).

However, note that the OHCI card has some internal limitations that
may prevent you from fully saturating the bus. For example, if you are
transmitting on more than one isochronous channel, the maximum total
bandwidth becomes lower than if you are transmitting on only one
channel. This is a hardware limitation of the OHCI card and there is
nothing the driver can do to work around it.

> Where will I run into bottlenecks first (e.g. chipset, DMA, PCI-bus, 
> user-space to kernel-space transfer)?

The OHCI card is the only limitation I've encountered on fast systems
(Athlon 1200 and Pentium 4 3GHz). The PCI bus may become a factor with
1394b speeds, especially if you are also using the same bus for disks
or ethernet. user/kernel transfer is not a problem since rawiso does
zero-copy DMA transmission and reception, and it can transmit more
than one packet per syscall, so you don't have to enter and exit the
kernel 8000 times per second :).

> Will it be possible (mainly by adopting the driver-code) to transmit 
> (isoch.) data even when no device is connected on the bus?

Rawiso will let you do this, as long as the OHCI card has this basic
capability.

I suggest you download the latest ieee1394 code from SVN (the
linux-2.4 branch if you are using kernel 2.4.x, or the trunk if you
are using kernel 2.5.x). You should also get the latest libraw1394
from SVN. Then check the linux1394-user list archives for sample code
that uses the new rawiso API. There is some basic documentation in
libraw1394.h, and Dan Dennedy and Travis Griggs are working on more
complete docs.

Dan




