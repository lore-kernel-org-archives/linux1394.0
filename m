From: =?ISO-8859-1?Q?=22Matthias_H=E4nel=22?= <t-stop@gmx.de>
MIME-Version: 1.0
References: <23916.1082643369@www17.gmx.net>
Subject: Re: Kernel 2.6.5 and asynchronous data transfer is slow
Message-ID: <22768.1083052467@www46.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 27 00:55:00 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I solved my trouble with kernel 2.6.x. It was the new scheduler witch
got me into this trouble :) I excesivly used sched_yield() to ensure
my user program doesn't not run appart from the incomming firewire 
packages. The most simple solution for this problem isto use

usleep(1);

instead of sched_yield() this should enforce the scheduler to switch
the running process if neccessary.

Matthias


> Hello,
> 
> Today, I tried to use the new kernel 2.6. First I tried 2.6.4
> and my user program didn't start transfer any data from the firewire
> device.
> The program uses the libraw1394 and the asynchronous data is transfered
> via
> ARM. The Arm-Handler should catch all these little packages :)
> So finally, I thought I will use the newer 2.6.5 kernel. The same
> behaviour.
> The program works with 2.4.x and the corresponding ieee1394 subsystem.
> After all these trys I "downgraded" my program. It does not calculate the
> buffers anymore. It just prints if there was a buffer. This notification
> is
> approximately 20 times slower than with kernel 2.4. Is there any
> restriction
> for asynchronous bandwith in the newer drivers? The libraw1394 is the same
> as I use with the older kernel. There is another behavoiur when I
> disconnect
> the device the nofication prints still run. It seems like there is a queue
> where the buffers are temporarily relocated. I looked through the raw1394
> driver code but I couldn't find anything. The code looks like the driver
> doesn't enqueue some buffers.
> 
> Thank you in advance
> Matthias Hänel




