From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: Minimize the latancy of DVTS
Message-ID: <20030221190743.A12123@morpheus>
References: <OF3B2DC6E7.069B6AE2-ONC1256CD4.00805032@guardianit.se>
Mime-Version: 1.0
In-Reply-To: <OF3B2DC6E7.069B6AE2-ONC1256CD4.00805032@guardianit.se>; from Mathias.Sundman@sungard.se on Sat, Feb 22, 2003 at 12:50:43AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 21 16:08:15 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: linux1394-devel@lists.sourceforge.net

Glad you are making progress!

* Mathias Sundman (Mathias.Sundman@sungard.se) wrote:
> Now, what bugs me is, that I don=B4t stay in the middle of my
> buffer. Either it starts to overflow or underflow. The only
> reason for this, as I can think of, would be that the frequency
> of the two busses are not exacly the same.

Hmm, this is interesting. Well, if the incoming transmission rate does
not match the outgoing transmission rate, you will have to deconstruct
the DV stream and re-packetize it yourself... Strip the empty packets
out of the incoming stream. Keep a buffer of the raw DV packets (plus
CIP headers), and trasmit them at the proper rate (inserting empty
packets and adjusting the CIP headers as necessary).

> I=B4m wondering what I can do to make the 2 busses as synchronised
> as possible. I suppose that it=B4s the node that is cycle master
> that is responsible for the frequency of the bus, right? So, can
> I force my system to become cycle master?

You can pass the "attempt_root=3D1" option to the ohci1394 driver; that
may allow you to become cycle master... But I would hope that you can
find a solution that doesn't require the Linux box to be cycl emaster.

> Is there an oscilator/crystal on the ieee1394 PCI adapter that
> is used to generate the 8 KHz clock, or does it use the PCI
> bus as its source?

I have no idea...

Regards,
Dan



