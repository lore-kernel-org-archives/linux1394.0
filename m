Subject: Re: Minimize the latancy of DVTS
Message-ID: <OF3B2DC6E7.069B6AE2-ONC1256CD4.00805032@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 15:51:18 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> You *may* be able to get things working with the write() API, but as
> the author of rawiso I highly recommend the callback API for this
> application :)

I took your advice and stayed with the callback API. After a lot
of trouble I finally have something working! Now I have a main
loop that select() on both the raw1394_fd and the ip socket fd.
When I=B4ve filled my own buffer to the half + the size of raw1394=B4s
internal buffer, I start the transmission. It seems to work
really nice. Thanks for your help.

Now, what bugs me is, that I don=B4t stay in the middle of my
buffer. Either it starts to overflow or underflow. The only
reason for this, as I can think of, would be that the frequency
of the two busses are not exacly the same.

I=B4m wondering what I can do to make the 2 busses as synchronised
as possible. I suppose that it=B4s the node that is cycle master
that is responsible for the frequency of the bus, right? So, can
I force my system to become cycle master?

Is there an oscilator/crystal on the ieee1394 PCI adapter that
is used to generate the 8 KHz clock, or does it use the PCI
bus as its source?

Regards
Mathias Sundman





