From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Multi Hardware Issue!
Message-ID: <20030730182531.A24784@morpheus>
References: <003901c35584$61289740$3572510a@Z8712.wabu.com> <1059488999.845.41.camel@dan> <00c001c3565c$36fdab80$3572510a@Z8712.wabu.com>
Mime-Version: 1.0
In-Reply-To: <00c001c3565c$36fdab80$3572510a@Z8712.wabu.com>; from cyang@psl.com.sg on Wed, Jul 30, 2003 at 01:34:14PM +0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 30 15:37:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yang Chang <cyang@psl.com.sg>
Cc: linux1394-devel@lists.sourceforge.net

* Yang Chang (cyang@psl.com.sg) wrote:
> I have a further question about multi-hardware. Is device driver
> which support multi-hardware the same as device driver which only
> support one piece of hardware? What I want to know is whether Linux
> kernol can automaticly process multi-hardware issue, or device
> driver must be made multi-hardware enabled before multi-hardware
> could be supported, such as including some multi-entity mangement
> module to handle different entity.

All the 1394 device drivers support multiple cards, buses, and
devices. The only potential problem is user-level software - any
program that uses libraw1394 must specify a "port number" to choose a
particular PCI card. Some libraw1394 programs hard-code port number 0,
so they are limited to the first PCI card. But most libraw1394
software offers an option to choose the port.

dv1394 and video1394 are a little bit different; they select a PCI
card based on the minor number of the device node.

I've personally been using two 1394 cards with no problems, both on
separate buses and on the same bus.

Regards,
Dan



