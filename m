Message-ID: <3DB661E8.6090402@softwarekombinat.de>
From: Norbert Wagner <nw@softwarekombinat.de>
MIME-Version: 1.0
Subject: Re: Best way to iso receive in kernel space?
References: <20021022145345.B8137@morpheus> <3DB5B0E2.9080302@softwarekombinat.de> <3DB613D4.8020900@maasdigital.com> <3DB65BEC.4030106@softwarekombinat.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 01:58:01 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Just a little muttering to myself:

Norbert Wagner wrote:
> Dan Maas wrote:
> 
>> OK... If it's not too late to change the v4l2 interface, I'd highly 
>> recommend allowing user-space drivers.
 >
> It might just in time, but with some kind of "pipe" device ( the one Dan 
> Dennedy mentioned yesterday ) it should be possible without any API 
> changes. V4L2 is kernelspace - only anyway (no userspace libs are 
> provided by V4L2).
>

Thinking of it again: the "pipe-device" approach results in ~6 context switches 
for each transfered field -> 60*6 = 360 switches/sec for NTSC-fields...
( one syscall to queue and one to unqueue a buffer ( at least,  that's the way 
v4l2 does it )).

So a kernel-space driver is the new old target again...

Regards,
Norbert





