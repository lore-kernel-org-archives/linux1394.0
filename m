From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030213205604.A8063@morpheus>
References: <OF5B055A7C.050688F3-ONC1256CCD.0006D312@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF5B055A7C.050688F3-ONC1256CCD.0006D312@guardianit.se>; from Mathias.Sundman@sungard.se on Fri, Feb 14, 2003 at 02:28:47AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 13 17:57:04 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> Guess you=B4re right(Ofcource you are :)). It just bothers me that
> I should have to do another unneccessary memcpy. First from the
> IP packet into my own buffer, and then from there into the DMA
> buffer. With an API like the write() API, there would only be
> one memcpy.

Right but I think some kind of intermediate buffering is necessary, in
order to match the reception rate to the transmission
rate. (theoretically they should be equal, but in practice there will
probably be occasional delays in either the transmitter or receiver
due to interrupt handling latency)...

> Another nice type of API would have been something like
> the dv1394 API, where you could mmap the DMA buffer into
> userspace, and fill it with CIP packets from there. Then
> again, it would only be one memcpy.

Rawiso does mmap the DMA buffer. In the callback API, you are passed a
pointer directly into the DMA buffer. In the write() API, libraw
copies the data into the DMA buffer. It should be possible for write()
to also be zero-copy (transmit directly from the user-supplied
buffer), but I haven't implemented that yet.

Regards,
Dan



