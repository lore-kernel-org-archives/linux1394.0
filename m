From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: TSB43AB22/A Toshiba patch
Message-ID: <20050209195506.GC16141@conscoop.ottawa.on.ca>
References: <d120d50005020806122befb341@mail.gmail.com> <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 11:58:11 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rob Miller <rob@janerob.com>
Cc: dtor_core@ameritech.net, linux1394-devel@lists.sourceforge.net, willy@debian.org

First of all, sorry I didn't get to this yesterday.  Please understand
that, while this is presumably the only 1394 issue you're dealing with,
I'm tracking at least 10.


I'm trying to get a handle on what is actually wrong with this chipset.
Translated (not by me) from the Japanese page:

> can't use librettoL1's 1394 with redhat 8.0
> the problem is that the 1394 device's PCI config registers <mumble> become zero.
> (mumble == "the following", I believe, but may be "execpt for the following")
> OHCI registers base address, interrupt line
> also, <mumble> is <irrelevant?> TI extention register base address is clear.

So from that, setting PCI_INTERRUPT_LINE and PCI_BASE_ADDRESS_* makes
sense, but I can't see why PCI_CACHE_LINE_SIZE is touched.  This only
comes into play when mwi is in use, which is not the case (at no point
does ohci1394 do pci_set_mwi().)

Can you try the fix without 
pci_write_config_word(dev,PCI_CACHE_LINE_SIZE,toshiba_pcls);
or pci_read_config_word(dev,PCI_CACHE_LINE_SIZE,&toshiba_pcls);
and report if it still works?

If it doesn't work, try leaving those lines out but adding
pci_clear_mwi(dev);
after the mdelay(), on the off chance that the device thinks mwi is on.

The correct fix for this, if possible, is actually a pci quirk instead
of the dmi-based approach, but if reading PCI_CACHE_LINE_SIZE before 
pci_enable_device() really is necessary, this will be rather difficult.


Thanks,
Jody



