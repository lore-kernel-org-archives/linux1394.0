From: t-stop@gmx.de
MIME-Version: 1.0
References: <429236AD.7020806@s5r6.in-berlin.de>
Subject: Re: [PATCH] Rules for Dropping packages?
Message-ID: <23513.1116923335@www11.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue May 24 01:31:14 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>

Hi Stefan,
 
thank you for the quick reply.

> Matthias <t-stop@gmx.de> wrote:
> [...]
>  >> I wrote a patch to raw1394.c that restricts the incomming
>  >> packages to some amount of packages in my current case it is 32 MB.
> 
> About package dropping: It seems to me that this contradicts the 
> principle about the kernel implementing only mechanisms, not policy. 
> Moreover, I don't understand why anybody would drop packets from 
> asynchronous transactions. After all their whole point is guaranteed 
> delivery. Doesn't the link layer controller already take care of 
> situations when software doesn't supply receive buffers in time?

Sure, that was my assumption too. But in fact it isn't so since the kernel
is still running in case of debugging but the user space is locked ergo
nobody calls loop_iterate and therefore the queuing is infinite. In
practical use it means that if the kernel still acquires packages it may
swap these packages to disk since it's vmalloc allocated memory. I don't see
any other solution that to drop these packages in a defined way.
The Link Layer just bounces the packages by BUSY_X if the PC in this case
the kernel mode isn't able to receive new packages. Actually, it is just the
async FIFO that's still filled and then the LLC sends BUSY_X. There is no
further test.
 
>  >> I used almost the same package dropping mechanism as the isochronous
>  >> transfer. Actually, I think we don't have any chance to workaround
>  >> this problem as to drop some packages otherwise PC may lock up in
>  >> some cases. It's not a real lock up but a statical swapping to disk.
>  >> The only way to get out of this is to unplug the device and to wait
>  >> until the data was read back ;) I don't think it is good in all
>  >> cases.
> 
> Do you mean that the receive buffer automatically grows as packets 
> arrive? As far as I understand the matter, only your application program 
> would be able to resize the buffer. But I may be mistaken, not being a 
> libraw1394 user myself.

The actual incomming buffer that's provided through the libraw interface is
not the incomming buffer inside the raw1394 kernel mode driver. It's just a
user space buffer that may be filled afterwards. It doesn't depend if there
is a big buffer or not it just makes the problem much faster visible ;) I
found the problem with small FCP packages too. I had to wait for about an
hour and then my RAM (512MB) was filled too and the PC started to swap out.

> [...]
> > Attached you will find a patch that contains the package dropping
> > for asynchronous packages and my old _DISABLE_SPIN_LOCK patch. I found
> that
> > on Hyperthreading and SMP-systems this patch is essential to work
> without
> > complete lockup.
> [...]
> 
> What does lock up --- the kernel or a userspace application?
>
> Has the patch already been discussed in another thread? I don't find any 
> earlier thread about it in the archive.

I posted this patch 6 month ago. It wasn't really discussed and so I wanted
to resend it maybe it helps someone and solves problems. The problem is not
the userspace. The kernel locks up completely. I tried remote debugging
without any success. After that I went through the code and found that some
spin_lock's may be obsolete and so I found this patch. These spin_lock may
lock up the entire kernel. Actually, it is just the case if the user space
program doesn't respond anymore or is just killed. That means in normal
usage it's not visible but while developing it was pretty annoying to see
the kernel locking just if the application crashes. I tried everything with
2.4.x and found no problems. After some while I am pretty sure now it is the
new scheduling mechanism in 2.6.x that causes this behaviour. 

> I am not familiar with the guts of the raw1394 driver, but I highly 
> doubt that the fix would be to simply omit the locking. Rather, hunt 
> down the calls that lock each other up and reconsider their access logic.
> 
> If a userspace application hangs, make sure that it does not use the 
> same handle from libraw1394 in different threads. (Or has this been 
> changed in libraw1394 in the meantime?)

I think it is fixed by now, but my application uses only one raw1394 handle
in one thread.

Best regards
Matthias



