Date: Fri, 22 Jan 2010 11:26:28 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <4B595BEB.7000700@s5r6.in-berlin.de>
Message-ID: <alpine.DEB.1.10.1001221121310.22769@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
	<4B546B9E.5010509@s5r6.in-berlin.de> <4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="276953968-1752587259-1264155993=:22769"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-1752587259-1264155993=:22769
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: 8bit


> Since ohci_get_bus_time() is executed with preemption off and local IRQs
> off (i.e. is executed quickly) --- while the timer wrap interval is 64
> seconds --- a fix may actually be possible without an extra variable and
> cycle timer register read in the cycle64Seconds IRQ handler, and without
> locks.

Regarding preemption and IRQs off, I can see this in ioctl_get_cycle_timer 
where get_bus_time is called, but not directly in handle_registers (of 
core-transaction.c).  I suppose this in turn is called as address_callback 
in handle_exclusive_region_request and handle_fcp_region_request where the 
second disables interrupts, but then I start to get lost on how one 
gets there...

Newbie,
Håkan
--276953968-1752587259-1264155993=:22769--



