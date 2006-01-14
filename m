Message-ID: <43C8FC21.1080502@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: PL3507 and 2.6.14
References: <Pine.LNX.4.64.0601102048320.8624@ren> <43C55B94.1040905@s5r6.in-berlin.de> <Pine.LNX.4.64.0601122323330.8762@ren>
In-Reply-To: <Pine.LNX.4.64.0601122323330.8762@ren>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 14 05:29:13 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jeff Hansen <x@jeffhansen.com>
Cc: linux1394-devel@lists.sourceforge.net

Jeff Hansen wrote:
> I turned off pre-emption in the kernel, and now the SelfID works every
> single time.

That's actually bad news. My initial assessment was probably wrong; 
there might indeed be something wrong with ohci1394's interrupt handler 
(and/or with ieee1394 core functions which are called from ohci1394's 
interrupt handler).

Does Gentoo's kernel contain low latency related patches which are not 
available in Linus' kernel? Or could you check if kernel.org's latest 
2.6.14.x works for you with kernel preemption enabled?

Is ohci1394's interrupt handler sharing its interrupt with another 
driver's handler on your machine? Check with "cat /proc/interrupts".

Is your kernel configured for SMP?

(Note, I don't understand much of what we are delving into here.)

> However, the drive only gets loaded as an sbp2 device half of time...
> but at least it does get enumerated as a SCSI device at all.  It
> actually works very well when it does detect it as a hard drive.

What are the syslog messages of a failing session?

In case there are no messages from sbp2 among them, perhaps "modprobe 
ieee1394 disable_irm=1" before any other 1394 driver is loaded or one of 
the following patches helps:

"ieee1394: resume remote ports when starting a host (fixes device 
recognition)" (available in 2.6.15, applicable to 2.6.14.x)
http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff_plain;h=48622b7bde008387218a416586e9d072b385f1ae

"ieee1394: write broadcast_channel only to select nodes (fixes device 
recognition)" (available in 2.6.15, applicable to 2.6.14.x)
http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=commitdiff_plain;h=d51e86c18a479f1dbcef3aa20e58ad04d1233016
-- 
Stefan Richter
-=====-=-==- ---= -===-
http://arcgraph.de/sr/



