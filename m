Subject: Re: Minimize the latancy of DVTS
Message-ID: <OF9EFA841F.24F6BED0-ONC1256CDB.00025CDB@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 16:42:01 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

> > Anyway, I went back using dv1394 instead, and that had it=B4s benefits.
Now
> > I got the mmaped API I missed in raw1394, so I got one memcpy less,
which
> > made the cpu usage go down to halv, compared to using raw1394, that=B4s
nice.
>
> Really? I wonder why the dv1394 mmap API is performing better than
> rawiso, they should be almost the same! (hmm, you might want to try
> different irq_intervals in iso_xmit_init(), that could be the
> difference).
>
> rawiso does mmap the DMA buffer just like dv1394, the only difference
> is that you have to place packets in there one by one rather than
> contiguously. (this may change in a future rawiso version...)

Yes, but the problem is that the mmap buffer is not availible in
userspace all the time, only from the xmit handler. (Or atleast not
supposed to be used outside the xmit handler, or am I wrong?) That
works great for an application that can pull the packets right from
it=B4s source when the xmit handler is being called. In my application
I have a real time source, in form of the incomming IP packets. When
I recieve an IP packet I have to store it somewhere, and that adds
another memcpy, as I can=B4t move it directly into the DMA buffer
with raw1394, but I can with dv1394. Or am I wrong on this? Could
I copy the packets into the DMA buffer outside the xmit handler, and
then when I get called back just return with RAW1394_ISO_OKAY?


> Also, why is dv1394 working but rawiso not working? Is it because
> dv1394 buffers an entire frame at once? dv1394's timestamp algorithm
> is the same one in dvout.c.

dv1394 is working because I don=B4t mess with the empty packets, instead
I let dv1394 handle underflows, by letting it transmit the same frame
twice if I underflow, and if I overflow, I simply dropps the following
incomming CIP packet belonging to the same frame.

I could get the same behavior with raw1394, but as I was going to handle
the problem in a "frame oriented" way, I thought, why implement someing
that already exists?


> > 1, The small: How can I get notified of bus resets in dv1394.
>
> The best I can suggest is to use raw1394 - init a raw1394 handle for
> the device and set a raw1394 bus reset handler. (You can operate both
> dv1394 and raw1394 on the same card).

Okay, I=B4ll try that.


> If it really becomes a problem I could add a separate field from
> dropped_frames, like bus_resets, but that would be a hack... Better to
> just get everything switched over to rawiso!!

No, if I can use raw1394=B4s reset handler callback, I don=B4t see any
reason, why I=B4d need it in dv1394. Ofcource it would look nicer if
it was part of the same API, but as you=B4re moving away from dv1394,
it seems dumb wasting time on that!


Regards
      Mathias





