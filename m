From: Shawn Sulma <fw@athos.cx>
Subject: TSB43AB22/A IEEE-1394a-2000 on a Toshiba notebook
Message-ID: <20050106074440.GB3390@value>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan  5 23:45:08 2005
Content-type: text/plain; charset=us-ascii; munged=no
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

For the longest time (since I've owned the notebook), I've been
frustrated that the firewire on it never worked properly (at all) under
Linux.  You can find a couple of items entered by me in the dim past on
SourceForge.  The chipset has come up a couple of times on the mailing list. 
The response is disappointment at how screwed up Toshiba BIOS must be. (Here
I'm thinking specifically about
http://sourceforge.net/mailarchive/message.php?msg_id=7512120 )

So why am I making this post?  Because I've gotten firewire working on my
Toshiba Satellite 5100 notebook.

To be sure, I didn't devise the solution myself.  I found a patch for
getting ieee1394 running on a Libretto under Linux 2.4, and tried it out on
Linux 2.6.9. The patch came from a Japanese-language-only site (
http://nemaru.at.infoseek.co.jp/ specifically
http://nemaru.at.infoseek.co.jp/1394.html and
http://nemaru.at.infoseek.co.jp/file/1394_241827.diff.gz ).

I'm not a kernel hacker by any stretch of the imagination, nor a pci or
firewire one, but it looks simple enough.  I do know that with this, the
ohci module loads properly and everything seems to work fine after that. 
What I *don't* know is if this somehow trashes all other firewire
implementations.  Perhaps it should be wrapped with a check of some sort to
see if it's needed.

At any rate, I include the patch I've used below.  Essentially it's just the
same patch as above, only made against stock 2.6.9 sources.  No promises
that it won't wreck your machine, burn your toast, or ruin your marriage.

	Shawn Sulma

*** ohci1394.c.orig	2004-12-31 19:38:46.000000000 -0500
--- ohci1394.c	2005-01-06 02:03:42.000000000 -0500
***************
*** 3189,3199 ****
--- 3189,3210 ----
  	struct ti_ohci *ohci;	/* shortcut to currently handled device */
  	unsigned long ohci_base;
  
+ 	u16 data;
+ 
  	if (version_printed++ == 0)
  		PRINT_G(KERN_INFO, "%s", version);
  
+ 	pci_read_config_word(dev,PCI_CACHE_LINE_SIZE,&data);
+ 	
          if (pci_enable_device(dev))
  		FAIL(-ENXIO, "Failed to enable OHCI hardware");
+ 
+ 	mdelay(10);
+ 	pci_write_config_word(dev,PCI_CACHE_LINE_SIZE,data);
+ 	pci_write_config_word(dev,PCI_INTERRUPT_LINE,dev->irq);
+ 	pci_write_config_dword(dev,PCI_BASE_ADDRESS_0,pci_resource_start(dev, 0));
+ 	pci_write_config_dword(dev,PCI_BASE_ADDRESS_1,pci_resource_start(dev, 1));
+ 
          pci_set_master(dev);
  
  	host = hpsb_alloc_host(&ohci1394_driver, sizeof(struct ti_ohci), &dev->dev);



