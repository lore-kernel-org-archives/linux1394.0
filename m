From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030227203152.B26000@morpheus>
References: <OF9EFA841F.24F6BED0-ONC1256CDB.00025CDB@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF9EFA841F.24F6BED0-ONC1256CDB.00025CDB@guardianit.se>; from Mathias.Sundman@sungard.se on Fri, Feb 28, 2003 at 01:41:38AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 17:33:03 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> Yes, but the problem is that the mmap buffer is not availible in
> userspace all the time, only from the xmit handler.

Ah I see. I am looking at ways to solve this problem in the future.
Yes, the mmap buffer *is* available at all times, *but* the current
API doesn't really let you make use of it.=20

If you look at the source code for libraw, you will see that it just
places packets at a fixed spacing every time the card asks for more
packets. In fact, the kernel rawiso API allows packets to be placed
anywhere and queued at any time! So the functionality exists, it just
needs to be exposed through libraw. (you could even try this yourself,
if you directly called the RAW1394_IOC_ISO_QUEUE_PACKETS ioctl...)

There is some complexity here because rawiso is still somewhat tied to
the idea of a ringbuffer - it assumes packet #1 will always be
transmitted before packet #2. I am considering a change to the API
that would relax this assumption - instead of a linear ringbuffer of
packets, your application would work with arbitrary "groups" of
several packets. This way you could build up data in the mmap buffer
and transmit it in any order you want. (this functionality is also
important for digital camera applications that currently rely on
video1394). So it's "on the TODO list" :)

> dv1394 is working because I don=B4t mess with the empty packets
> ...
> I could get the same behavior with raw1394, but as I was going to handle
> the problem in a "frame oriented" way, I thought, why implement someing
> that already exists?

I understand, thanks.

Regards,
Dan



