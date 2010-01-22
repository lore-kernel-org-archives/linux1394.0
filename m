Message-ID: <4B59A7E0.50102@s5r6.in-berlin.de>
Date: Fri, 22 Jan 2010 14:28:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001221121310.22769@org-pc51.fy.chalmers.se>
	<4B59A60E.1020606@s5r6.in-berlin.de>
In-Reply-To: <4B59A60E.1020606@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

Stefan Richter wrote:
> [ioctl_get_cycle_timer is process context but disables preemption and
> local IRQs in order to read bus time and local time
> quasi-simultaneously.  handle_registers is called from the AR-req
> tasklet via handle_exclusive_region_request with no locks held, i.e. in
> soft IRQ context which can be preempted by IRQs.]

...except when handle_registers is called by a requester on the local
node --- which may happen in process context by any caller of
fw_send_request, no locks held, fully preemptible.  %-/
-- 
Stefan Richter
-=====-==-=- ---= =-==-
http://arcgraph.de/sr/



