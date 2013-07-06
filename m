Date: Sat, 6 Jul 2013 16:51:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] Put bus_reset_work into it's own workqueue.
Message-ID: <20130706165159.76213652@stein>
In-Reply-To: <eae029975306e17265efe1cc539545e1@gatzka.org>
References: <1369455723-1584-1-git-send-email-stephan.gatzka@gmail.com>
	<20130525124405.3fe5247e@stein>
	<a4fd9cd7b2050f3b46c5359d60bcbe99@gatzka.org>
	<eae029975306e17265efe1cc539545e1@gatzka.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: stephan.gatzka@gmail.com
Cc: linux1394-devel@lists.sourceforge.net

On Jul 02 Stephan Gatzka wrote:
> Now I wanted to merge the fix form our 3.4.x kernel into linux1394. But 
> I saw that module intialization done using
> 
> module_pci_driver(fw_ohci_pci_driver);
> 
> But there seems to be no hook to intialize something per driver (what I 
> want to do to allocate a per driver workqueue). So shall I revert
> 
> fe2af11c220c7bb3a67f7aec0594811e5c59e019
> 
> and go back to
> 
> static int __init fw_ohci_init(void)
> and
> static void __exit fw_ohci_cleanup(void)

Yes, as discussed in May, the ohci.c part of fe2af11c220c needs to be
reverted in order to add the per-driver workqueue.
-- 
Stefan Richter
-=====-===-= -=== --==-
http://arcgraph.de/sr/



