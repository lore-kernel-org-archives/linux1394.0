Message-ID: <3EB1A05D.2050408@gmx.de>
From: Matthias Wenzel <maZZoo@gmx.de>
MIME-Version: 1.0
Subject: Re: isochronous bandwith
References: <XFMail.20030501145736.balazs.konya@quark.lu.se> <3EB159F6.3010409@gmx.de> <20030501171241.A10947@morpheus>
In-Reply-To: <20030501171241.A10947@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May  1 15:33:01 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> * Matthias Wenzel (maZZoo@gmx.de) wrote:
> 
>>Could anyone confirm whether it is possible to transmit the full 400 
>>Mbps in isochronous transfer mode.
> 
> With the new rawiso API you can easily max out the OHCI card. (the old
> video1394 API can probably do this too).

Good hint. Probably the easiest way to quickly check out the isoch 
transfers in detail. Still I will have to blow up the specified 80% 
bandwith to something close to 100% in the low-layer driver.

> However, note that the OHCI card has some internal limitations that
> may prevent you from fully saturating the bus. For example, if you are
> transmitting on more than one isochronous channel, the maximum total
> bandwidth becomes lower than if you are transmitting on only one
> channel. This is a hardware limitation of the OHCI card and there is
> nothing the driver can do to work around it.

I want to use one single isoc transfer (transmit) only. Async disabled. 
Sorry for confusion.

>>Where will I run into bottlenecks first (e.g. chipset, DMA, PCI-bus, 
>>user-space to kernel-space transfer)?
> 
> The OHCI card is the only limitation I've encountered on fast systems
> (Athlon 1200 and Pentium 4 3GHz). The PCI bus may become a factor with
> 1394b speeds, especially if you are also using the same bus for disks
> or ethernet. user/kernel transfer is not a problem since rawiso does
> zero-copy DMA transmission and reception, and it can transmit more
> than one packet per syscall, so you don't have to enter and exit the
> kernel 8000 times per second :).

Good news for me :)

>>Will it be possible (mainly by adopting the driver-code) to transmit 
>>(isoch.) data even when no device is connected on the bus?
> 
> Rawiso will let you do this, as long as the OHCI card has this basic
> capability.

even more of that stuff. Is it really a HW-limitation that may not let 
me do this. I guess I have to check out the chipsets myself...

> I suggest you download the latest ieee1394 code from SVN (the
> linux-2.4 branch if you are using kernel 2.4.x, or the trunk if you
> are using kernel 2.5.x). You should also get the latest libraw1394
> from SVN. Then check the linux1394-user list archives for sample code
> that uses the new rawiso API. There is some basic documentation in
> libraw1394.h, and Dan Dennedy and Travis Griggs are working on more
> complete docs.

Sounds like it's time to get my application into concrete.

thanks a lot for hints so far.

Matthias


-- 
good from far
far from good
windows (tm).




