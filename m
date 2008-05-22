Message-ID: <4835B963.9030501@s5r6.in-berlin.de>
Date: Thu, 22 May 2008 20:20:19 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
References: <20080513152428.GA6427@redhat.com>	
	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>	
	<20080513171528.GA12727@redhat.com>	
	<BB545CF4-A1AA-4779-A85D-66E68AE620EC@MIT.EDU>	
	<4829DCB0.7060409@s5r6.in-berlin.de>
	<4829E3F0.3040500@joow.be>	 <482F0F16.30502@s5r6.in-berlin.de>	
	<FCBAD536-5EE4-4EAD-B877-4E097A6E820E@mit.edu>	
	<59ad55d30805220721t5242a845l8fe129e6f293f47f@mail.gmail.com>	
	<616AA619-814C-4627-B28A-D82AA9F6F8BE@mit.edu>
	<59ad55d30805220732r6a821dd6q4ca489f514de5ce9@mail.gmail.com>
In-Reply-To: <59ad55d30805220732r6a821dd6q4ca489f514de5ce9@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
Cc: Jay Fenlason <fenlason@redhat.com>, David Moore <dcm@mit.edu>, linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Kristian Høgsberg wrote:
> On Thu, May 22, 2008 at 10:26 AM, David Moore <dcm@mit.edu> wrote:
>> IIDC cameras are only capable of using channels 1-16.  So in that
>> case, it's useful to restrict the channel allocation to those channels.
>>
>> Like I said, it's not a big deal to me if there are strong feelings
>> against it though.
> 
> Ah, ok.  No, that's a valid point, that's the kind of use case I was
> looking for.  I'm wondering whether we need a full bitmask mechanism
> though or if it would suffice with just a max_channel argument type of
> thing...

Whether the set of acceptable channels is described as a from...to or as 
a bitmask won't influence the in-kernel code much.

However, we could leave it out of the kernel and require userspace to 
iterate over the set of channels until allocation succeeds.  To 
facilitate that, the channel allocation ioctl should return the 
channels_available register contents.

One thing I'm wondering while skimming through the firewire-cdev.h part 
of the patch:  What's preferable --- one swiss army knife ioctl for all 
sorts of business with the IRM, or two or four or so but narrower 
defined ioctls?  I suppose I could answer that myself by looking at what 
kinds of in and out data the IR related operations would have...
-- 
Stefan Richter
-=====-==--- -=-= =-==-
http://arcgraph.de/sr/



