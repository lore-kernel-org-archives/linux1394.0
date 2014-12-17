Message-ID: <549173D3.3010103@ladisch.de>
Date: Wed, 17 Dec 2014 13:15:15 +0100
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: Firewire IOCTL's
References: <CAG-GW+frAosO9BFU+3YK_X+hKPFX=Q9TstiAg1zt4z9v30CUNg@mail.gmail.com>
In-Reply-To: <CAG-GW+frAosO9BFU+3YK_X+hKPFX=Q9TstiAg1zt4z9v30CUNg@mail.gmail.com>
Content-Type: text/plain; charset="windows-1252"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ivan de Meillon <idemeillon@gmail.com>
Cc: linux1394-devel@lists.sourceforge.net

Ivan de Meillon wrote:
> Hi Stefan

I will answer anyway ...

> Where is the handler located to handle the IOCTL _RAW1394_IOC_ISO_XMIT_PA=
CKETS_
>  in the /dev/raw1394 device?
> [...]
> on a linux kernel 3.8

The kernel does not have a /dev/raw1394 device; the API was changed
a long time ago.

> the function ieee1394_iso_xmit_write(=85) performs a IOCTL to the device,
> and i want to debug and determin if the Firewire driver receives the
> correct data.

That would be ioctl_queue_iso() in drivers/firewire/core-cdev.c.

> i can send a audio stream over firewire but the audio data are being
> overriden / partially copied to/from the Firewire buffers.

So the problem is not that the CPU sees wrong data, but the controller?

> intel Xscale435

You mean IXP435?

> coherent DMA is enabled in the kernel.

What exact option is this?  If this option tells the kernel that the
hardware supports coherent DMA, then it would be wrong to enable it on
hardware that does not support it.


Regards,
Clemens



