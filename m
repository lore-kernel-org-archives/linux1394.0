From: Jeff Hansen <x@jeffhansen.com>
Reply-To: Jeff Hansen <x@jeffhansen.com>
Subject: Re: PL3507 and 2.6.14 
Message-ID: <Pine.LNX.4.64.0601141051020.8874@ren>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 14 09:53:03 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 14 Jan 2006, Stefan Richter wrote:

> Jeff Hansen wrote:
> >  I turned off pre-emption in the kernel, and now the SelfID works every
> >  single time.
>
> That's actually bad news. My initial assessment was probably wrong; there
> might indeed be something wrong with ohci1394's interrupt handler (and/or
> with ieee1394 core functions which are called from ohci1394's interrupt
> handler).
>
> Does Gentoo's kernel contain low latency related patches which are not
> available in Linus' kernel? Or could you check if kernel.org's latest
> 2.6.14.x works for you with kernel preemption enabled?
>
As far as I know Gentoo doesn't have any patches that relate to pre-emption
directly, they're mostly just a lot of oops-fixes.  You can find out more
about the Gentoo patches at:

http://dev.gentoo.org/~dsd/genpatches/

>From what I hear, Gentoo is a lot closer to Linus' kernel than most other
distros.

> Is ohci1394's interrupt handler sharing its interrupt with another
> driver's handler on your machine? Check with "cat /proc/interrupts".
>
It is, with my radeon video card.

> Is your kernel configured for SMP?
>
No.

> (Note, I don't understand much of what we are delving into here.)
>
> >  However, the drive only gets loaded as an sbp2 device half of time...
> >  but at least it does get enumerated as a SCSI device at all.  It
> >  actually works very well when it does detect it as a hard drive.
>
> What are the syslog messages of a failing session?
>
> In case there are no messages from sbp2 among them, perhaps "modprobe
> ieee1394 disable_irm=1" before any other 1394 driver is loaded or one of
> the following patches helps:
>
> "ieee1394: resume remote ports when starting a host (fixes device
> recognition)" (available in 2.6.15, applicable to 2.6.14.x)
> http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=com
> mitdiff_plain;h=48622b7bde008387218a416586e9d072b385f1ae
>
> "ieee1394: write broadcast_channel only to select nodes (fixes device
> recognition)" (available in 2.6.15, applicable to 2.6.14.x)
> http://www.kernel.org/git/?p=linux/kernel/git/torvalds/linux-2.6.git;a=com
> mitdiff_plain;h=d51e86c18a479f1dbcef3aa20e58ad04d1233016

I actually have been using linux1394 from subversion, so (I think) I already
have those patches in my modules.

I actually went back to the pre-emptive kernel (Gentoo's), and used a
different physical port on my firewire card, and it appears to be working
fine.  The only problem is that the device does not get recognized if I turn
it on while it's plugged in, i.e. I have to turn on the device, *then* plug
it in, and it works fine.  So, it may have just been a crummy port after
all.  Do you want me to try the stock kernel still?

-Jeff Hansen



