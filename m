Message-ID: <4B573D98.1020303@joow.be>
Date: Wed, 20 Jan 2010 18:30:00 +0100
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: read_cycle_timer backwards for sub-cycle 0000, 0001
References: <alpine.DEB.1.10.0912302251280.19198@org-pc51.fy.chalmers.se>	<4B3BE2B7.5030301@s5r6.in-berlin.de>	<4B4AE827.8090205@s5r6.in-berlin.de>
	<alpine.DEB.1.10.1001112115100.4054@org-pc51.fy.chalmers.se>
	<4B541DE6.7070004@ladisch.de> <4B546B9E.5010509@s5r6.in-berlin.de>
	<4B56C59A.9090902@ladisch.de>
In-Reply-To: <4B56C59A.9090902@ladisch.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, =?ISO-8859-15?Q?H=E5kan_Johansson?= <f96hajo@chalmers.se>

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> [...] But _if_ a kernel driver for audio streaming needs this feature
>> too (does it?),
> 
> I'll need just the cycle number.
> 
>> Would be good if it can be implemented within the execution context of
>> the read-cylce-timer ioctl like Håkan suggested, rather than in an extra
>> timer context like I mentioned.
> 
> The patch below is loosely based on Håkan's idea.  It's a hardware-
> specific workaround, so I've put it into ohci.c.  With it, all errors
> appear to get caught.
> 
> When testing on my VT6308, 0.450 % of all get_bus_time calls execute the
> loop more than once.
> 
> What other controllers have cycle counter problems?

NEC uPD72874.

Pieter



