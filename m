Message-ID: <3E5FE7E5.1080600@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: Jack Audio/MIDI/mLAN stuff - conversations here?
References: <NDBBLGIKBJENLAMOLFHGEEPMBIAB.mknecht@controlnet.com>
In-Reply-To: <NDBBLGIKBJENLAMOLFHGEEPMBIAB.mknecht@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb 28 14:52:11 2003
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Linux-1394-X-Dev <linux1394-devel@lists.sourceforge.net>

Mark Knecht wrote:
> 2) 61883 related stuff - what exists and what needs to be developed to
> generate, transmit and receive 61883 type packets? I think that Manfred's
> work does reception only. Is this correct?

This is correct.

Transmission can be done using Kristian H=F8gsberg's amdtp kernel module=20
(together with the transmit program he posted to this list a while ago).=20
This is a kernel module, but if the rawiso API works, it could easily be=20
ported to user space.

> 3) Connection management - most all of these protocols seem to use the PCR
> concepts, which I do not understand well at all.

Yes. PCRs are the concept of IEC 61883 to manage isochronous=20
connections. And since almost all isochronous transmission of multimedia=20
data is based on IEC 61883, plug control registers are always involved.

Manfred




