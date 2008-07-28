Message-ID: <488D6E30.9090905@s5r6.in-berlin.de>
Date: Mon, 28 Jul 2008 08:58:56 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: 1394 not initialized on Gentoo
References: <b1d8b0a70807270032r61611509sea89d5bbe80859dc@mail.gmail.com>	
	<488C4053.6020402@s5r6.in-berlin.de>
	<b1d8b0a70807272058u5b111e91ud84035f93aefdef@mail.gmail.com>
	<488D65C3.6090105@s5r6.in-berlin.de>
In-Reply-To: <488D65C3.6090105@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Daniel Jircik <djircik@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> In that case there _may_ be a problem between the cards and the 
> motherboard's PCI subsystem.  A driver bug cannot be ruled out yet 
> either,

PS:  Given these messages from one of your postings on kino-dev,
>>> [  130.422163] hub 1-3:1.0: Cannot enable port 2.  Maybe the USB cable is bad?
>>> [  131.433053] hub 1-3:1.0: cannot disable port 2 (err = -110)
>>> [  132.443924] hub 1-3:1.0: cannot disable port 2 (err = -110)
>>> [  132.443924] sr 6:0:0:0: Device offlined - not ready after error recovery
>>> [  132.443926] sr 6:0:0:0: rejecting I/O to offline device
>>> [  132.443926] sr 6:0:0:0: rejecting I/O to offline device
>>> [  137.432431] hub 1-3:1.0: hub_port_status failed (err = -110)
it maybe that also other PCI devices or the kernel in general have 
problems with the motherboard chipset.  Although such errors could 
perhaps also have been caused by the interrupt storms which you got 
earlier with ohci1394.

Anyway, you should check whether you have the latest BIOS.  Also, an 
update to kernel 2.6.26 may be worth a try since your motherboard is 
fairly new hardware.
-- 
Stefan Richter
-=====-==--- -=== ===--
http://arcgraph.de/sr/



