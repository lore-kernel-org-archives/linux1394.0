Date: Fri, 22 Jan 2010 11:04:35 +0100
From: =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
In-Reply-To: <4B5976DF.4020301@ladisch.de>
Message-ID: <alpine.DEB.1.10.1001221100570.22769@org-pc51.fy.chalmers.se>
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>
	<4B3BE2B7.5030301@s5r6.in-berlin.de>
	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de>
	<4B546B9E.5010509@s5r6.in-berlin.de> <4B56C59A.9090902@ladisch.de>
	<alpine.DEB.1.10.1001212327390.923@org-pc51.fy.chalmers.se>
	<4B595BEB.7000700@s5r6.in-berlin.de> <4B5976DF.4020301@ladisch.de>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="276953968-177253332-1264154681=:22769"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, Pieter Palmers <pieterp@joow.be>

--276953968-177253332-1264154681=:22769
Content-Type: text/plain; charset="iso-8859-1"; format=flowed
Content-Transfer-Encoding: 8bit


On Fri, 22 Jan 2010, Clemens Ladisch wrote:

> Stefan Richter wrote:
>> One other thing:  ohci->bus_seconds is incremented every 64 seconds, but
>> prepended to cycle_time which contains 7 bits of cycleSeconds.  Don't we
>> have one bit duplicated here?
>
> irq_handler() does:
> 	if (event & OHCI1394_cycle64Seconds) {
> 		cycle_time = reg_read(ohci, OHCI1394_IsochronousCycleTimer);
> 		if ((cycle_time & 0x80000000) == 0)
> 			atomic_inc(&ohci->bus_seconds);
> 	}
>
> A better name would be bus_128_seconds.

True...  Based on Stefan's suggestion, I'm working on a way to try to 
resolve the issues by incrementing bus_seconds on every 64 seconds and 
aligning the bottom bit with the top cycle counter bit, thereby getting 
the extra variable needed.

I also think that if one changes the order of the cycle counter read and 
the read of bus_seconds inside ohci_get_bus_time, the second (unverified) 
problem becomes the same as the first, as bus_seconds then in both cases 
is 'older' and can be treated with the same medicin.

Cheers,
Håkan
--276953968-177253332-1264154681=:22769--



