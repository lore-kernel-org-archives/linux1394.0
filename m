Message-ID: <3DB65BEC.4030106@softwarekombinat.de>
From: Norbert Wagner <nw@softwarekombinat.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Best way to iso receive in kernel space?
References: <20021022145345.B8137@morpheus> <3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 01:32:04 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
>> But perhaps I can find some hooks to use your module "from the 
>> inside", or I try to find a way to somehow provide a v4l2 device from 
>> userspace...
>> As V4L2 uses some kind of ringbuffer, too, it might be possible to let 
>> the raw-iso buffer be in fact the v4l2 buffer.  I'll know after I 
>> looked at the code...
 >
> OK... If it's not too late to change the v4l2 interface, I'd highly 
> recommend allowing user-space drivers.

It might just in time, but with some kind of "pipe" device ( the one Dan Dennedy 
mentioned yesterday ) it should be possible without any API changes. V4L2 is 
kernelspace - only anyway (no userspace libs are provided by V4L2).

> I'm not sure it would be a good idea to use the rawiso ringbuffer 
> directly as the v4l2 ringbuffer. When DV is received you have to strip 
> out isochronous headers and empty packets, and when transmitting DV you 
> must packetize the data correctly. It would be best if these operations 
> were hidden from high-level programs; they should use a simple 
> frame-based interface like dv1394.

You are right, I forgot the headers and I have to track field boundaries, too.
The V4L2 interface is frame (or field) - based. There are quite a lot of 
different frame formats a driver may choose to deliver ( interlaced, top/buttom 
fields only, fields alternating, ... ) and even more color encodings (YUVU, 
Y2P1, ..., RGBxx, ... ). A simple "extract fields from iso-buffers and copy them 
into v4l-buffers" - approach suffice, I guess.

<snip>

>> If there's something I can help you with - I currently have the time 
>> to do so...
> 
> The most important thing is to make sure that we can implement the 
> rawiso API on PCILynx cards. I've already written the low-level 
> implementation for ohci1394.c (lines 980-1650). I don't have specs or 
> hardware for PCILynx, so my concern is that there might be some problem 
> with the API that prevents it from being implemented on those cards. I 
> don't want that to happen... But, I'm not terribly worried - my upcoming 
> changes to the user-space API should allow a lot of flexibility for 
> future changes in the underlying implementation.

Sorry, I don't have a PCILynx card, either - not much I can do there ... :-(

> The rest of the remaining work on rawiso is just cosmetic. I'll try to have
> it done by the end of the week. Lots of people could benefit from it.

That's for sure, I am one of them =;-) .

Regards,
Norbert




