From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: isochronous bandwith
Message-ID: <20030501190605.A11097@morpheus>
References: <XFMail.20030501145736.balazs.konya@quark.lu.se> <3EB159F6.3010409@gmx.de> <20030501171241.A10947@morpheus> <3EB1A05D.2050408@gmx.de>
Mime-Version: 1.0
In-Reply-To: <3EB1A05D.2050408@gmx.de>; from maZZoo@gmx.de on Fri, May 02, 2003 at 12:31:57AM +0200
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 16:07:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Matthias Wenzel <maZZoo@gmx.de>
Cc: linux1394-devel@lists.sourceforge.net

Sounds like you have a good start Matthias.

Please understand, the rawiso API is just an extremely thin wrapper
over the basic OHCI DMA functionality. It will let you do anything the
OHCI card is willing to do.

If you push the OHCI card beyond its internl bandwidth limit, you will
see strange behavior such as DMA contexts freezing and not being able
to re-start them. There is a printk() in the OHCI driver that detects
this situation and warns you what has happened.

(eventually, we may need to add code into the driver that prevents the
user from over-driving the OHCI card, since this is a sort of
denial-of-service attack. But for now, the driver will not stop you :)

The OHCI spec doesn't say very much about these limits, so you'll need
to experiment a little bit...

In regards to max. packet sizes: currently the rawiso support in the
OHCI driver does not allow packets larger than one page, and does not
allow packets that span more than one page. However, it would be easy
to remove these limitations - you just need to break such packets into
more than one DMA descriptor. I would be very happy if you would be
willing to implement this for us. I suggest you download a copy of the
OHCI spec and look at ohci_iso_xmit_queue() in ohci1394.c.

Regards,
Dan



