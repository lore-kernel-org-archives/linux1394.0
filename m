From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: TSB43AB22/A Toshiba patch
Message-ID: <20050209214436.GE16141@conscoop.ottawa.on.ca>
References: <d120d50005020806122befb341@mail.gmail.com> <Pine.LNX.4.61.0502082142380.10635@vista.rtm.home> <20050209195506.GC16141@conscoop.ottawa.on.ca> <Pine.LNX.4.61.0502092111140.16823@vista.rtm.home>
Mime-Version: 1.0
In-Reply-To: <Pine.LNX.4.61.0502092111140.16823@vista.rtm.home>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  9 13:47:46 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Rob Miller <rob@janerob.com>
Cc: dtor_core@ameritech.net, linux1394-devel@lists.sourceforge.net, willy@debian.org

On Wed, Feb 09, 2005 at 09:27:50PM +0100, Rob Miller wrote:

> >Can you try the fix without
> >pci_write_config_word(dev,PCI_CACHE_LINE_SIZE,toshiba_pcls);
> >or pci_read_config_word(dev,PCI_CACHE_LINE_SIZE,&toshiba_pcls);
> >and report if it still works?
> 
> it still works !  with both the read_config and write_config commented 
> out.  Still required is the dev->current_state = 4; before the 
> pci_enable_device(dev); or it works only on a fresh boot and not on the 
> kernel's swsusp.

Good that the PCI_CACHE_LINE_SIZE stuff isn't required.  Can you add
printk("dev->current_state=%d\n", dev->current_state);
before you set the current_state and report what's shown in your kernel
logs?

Thanks,
Jody




