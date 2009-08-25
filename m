Message-ID: <4A94190D.7030006@cam.ac.uk>
Date: Tue, 25 Aug 2009 18:02:05 +0100
From: Jonathan Cameron <jic23@cam.ac.uk>
MIME-Version: 1.0
Subject: Re: Ricoh R5C832, any known problems with new stack?
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<4A7CB515.9080802@s5r6.in-berlin.de>	<4A9405B2.5030606@cam.ac.uk>
	<4A9411A4.7070100@s5r6.in-berlin.de> <4A941500.7020209@cam.ac.uk>
In-Reply-To: <4A941500.7020209@cam.ac.uk>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Cameron <jic23@cam.ac.uk>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jonathan Cameron wrote:
> Stefan Richter wrote:
>> Jonathan Cameron wrote:
>>> I'm never getting any frames whatsoever from this one.
>> # echo 4 > /sys/module/firewire_ohci/parameters/debug
>>
>> switches interrupt event logging on.  Watch the kernel log for "IR" events.
> 
> Hi Stefan,
> 
> Getting lots of
> 
> firewire_ohci: IRQ 00000080 IR event
> 
> whilst it is trying to get frames.
> 
> Nothing else in there after an initial burst on connection.
> 
> What should this look like?
> 
Curious. Rather different response on a restart.

Now I don't have any IR lines at all, just a lot of
AT_req and AR_resp.




