From: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Reply-To: =?ISO-8859-1?B?TWF0dGhpYXMgSORuZWw=?= <matthias@php-site.de>
Message-ID: <127918841.20040424130525@php-site.de>
Subject: Re: Kernel 2.6.5 and asynchronous data transfer is slow
In-Reply-To: <23916.1082643369@www17.gmx.net>
References: <21539.1082633034@www56.gmx.net> <23916.1082643369@www17.gmx.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 24 04:05:01 2004
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

Today, I read in a paper that the linux 2.6 kernel has a different
threading behavior. So, probably that is the problem with my slow
program. Actually, I use a pthread on prio 99 the call loop_iterate().
I assume that's not a good idea anymore. If I don't use the prio 99
my program doesn't run on 2.4 probperly. Hhm, I am a little bit
confused by this change in the kernel code.

Cheers
Matthias


> Today, I tried to use the new kernel 2.6. First I tried 2.6.4
> and my user program didn't start transfer any data from the firewire device.
> The program uses the libraw1394 and the asynchronous data is transfered via
> ARM. The Arm-Handler should catch all these little packages :)
> So finally, I thought I will use the newer 2.6.5 kernel. The same behaviour.
> The program works with 2.4.x and the corresponding ieee1394 subsystem.
> After all these trys I "downgraded" my program. It does not calculate the
> buffers anymore. It just prints if there was a buffer. This notification is
> approximately 20 times slower than with kernel 2.4. Is there any restriction
> for asynchronous bandwith in the newer drivers? The libraw1394 is the same
> as I use with the older kernel. There is another behavoiur when I disconnect
> the device the nofication prints still run. It seems like there is a queue
> where the buffers are temporarily relocated. I looked through the raw1394
> driver code but I couldn't find anything. The code looks like the driver
> doesn't enqueue some buffers.





