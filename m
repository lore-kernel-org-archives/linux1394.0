Message-ID: <4AA27972.5010905@s5r6.in-berlin.de>
Date: Sat, 05 Sep 2009 16:45:06 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: libraw1394 and kernel API/ABI
References: <4A7C34A6.3030306@s5r6.in-berlin.de>	<1249656488.3886.36.camel@localhost.localdomain>	<4A7C7749.9080209@s5r6.in-berlin.de>	<27dd34e60908101608n46156f3eg62b4b5e360a2e79@mail.gmail.com>	<4A9E7629.60007@s5r6.in-berlin.de>	<1251902998.3383.15.camel@localhost.localdomain>	<4A9FF6D6.6000706@s5r6.in-berlin.de>	<20090905125304.29552.qmail@stuge.se>	<tkrat.02a6faaa74790deb@s5r6.in-berlin.de>
	<20090905135518.8676.qmail@stuge.se>
In-Reply-To: <20090905135518.8676.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Stefan Richter wrote:
>>> Of course it's always way best to have apps without dependencies, but
>>> if the complexity in, say, libraw1394 is always needed for getting an
>>> appropriately cooked interface to the data, then better have it in a
>>> library than in the kernel I think.
>> 
>> The isochronous reception part of <linux/firewire-cdev.h> seems to be
>> the only one that is really tricky; the rest looks straight-forward at
>> least to me.  Except for the usual rough edges of ioctl based
>> interfaces, i.e. not being truly type safe, and for the need of (mostly
>> trivial) boiler plate code like /dev/fw* file selection and so on.
>>
>> Compared to that, the raw1394 ABI is more obscure and was never intended
>> to be used without libraw1394 AFAIU.
> 
> Sorry, are you weighing raw1394 against firewire-cdev? I was more on
> the track of weighing libraw1394 vs. (firewire-cdev, or would it be
> raw1394 based on firewire-cdev?)

I think I wanted to say that the raw1394 kernel ABI was (probably) 
designed with the intention to hide it behind the library, while the 
firewire-cdev ABI was not geared towards any specific library from the 
outset.

The difficulties with the isochronous part of the firewire-cdev ABI were 
to a large degree caused by mine and Kristian's unawareness of the fact 
that dual buffer IR DMA is not available on about half of all hardware, 
and buggy on some of the hardware which offers it.

> My use of 1394 is for video transport. If there is a nice kernel ABI
> (firewire-cdev?) that I can use without a lot of extra work then
> that's absolutely the ideal. If I'm better off using a library that's
> OK too, but I would prefer using the kernel interface at this point,

I'd personally encourage new development to be based on firewire-cdev 
rather than libraw1394, because of the mentioned deficiencies of 
libraw1394 v1...v2's API.

I have been thinking about whether it's time for a libraw1394 v3 or a 
libfirewire, but I am too disconnected from application programmers 
needs to trust my judgement there.  Such a library would only make sense 
if it /really/ helps share boring boiler plate code, and/or if it helps 
to shield developers from difficulties with the kernel interface.  The 
latter would primarily be the IR issue, but that cannot be solved in 
userspace alone.

So, are you using IT or IR or both?

If IR, are you dealing with a stream format with variable packet size?

If yes, how would you like to have a choice between dual-buffer (where 
it works) and a necessarily CPU intensive fallback (where dual-buffer 
doesn't work) be presented to userspace?  (Should the fallback be 
implemented in userspace or in kernelspace?)

Would application programmers want a choice to use packet-per-buffer 
even on hardware on which dual-buffer is available?

(Input from other active or former or aspiring application developers to 
this subject would be very appreciated as well of course.)

> because the user impression is that libraw1394 is lagging behind a
> little.

This reminds me that I wanted to come forward with a fix of the reported 
node-removed handling bug...
-- 
Stefan Richter
-=====-==--= =--= --=-=
http://arcgraph.de/sr/



