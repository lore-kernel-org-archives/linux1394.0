Subject: Re: Minimize the latancy of DVTS
Message-ID: <OFD4B3C751.A7B6818F-ONC1256CCC.007F2BDF@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 13 15:28:03 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> > If I also transmit the empty CIP packets over IP to the other
> > mashine, and simply sends them out in the same way as I recieved
> > them, will I get the timing right then, or is it better to let the
> > recieving mashine reinsert empty packets where it=B4s apropriate?
>
> I think it will be OK to pass the empty packets through, as long as
> you make sure the CIP timestamps are correct for the first full packet
> of each frame.

I=B4ve now almost successfully rewritten dvts from scratch using
raw1394. The sending side (The one that recieves CIP packets
and transmitts IP packets) works great, but on the other side
I=B4m having a little trouble.

I started of trying to use the standard raw1394 API where you
setup a handler which is called via raw1394_loop_iterate().
That did work, but I didn=B4t feel like I had control over
the status of buffer, and it felt wrong to be called back
to supply packets. In this application I KNOW when I=B4ve
recieved a new packet via IP, and then I want to copy
that right into the DMA buffer.

So, I did an attempt to use the other write-blocking API,
which felt much more straight-forward for this application.

But, I got stuck on this: How do I know on what cycle the
packet will be tranmitted, so I can set the CIP timestamps?

Regards
Mathias Sundman





