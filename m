Subject: Re: Minimize the latancy of DVTS
Message-ID: <OFE8E3671A.A930B530-ONC1256CD9.00488BF2@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 06:02:01 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> > The adjustment I make to protect against underflow seems to
> > work fine, but if I=B4m about to overflow and increases
> > the distance between the empty packets, once every frame,
> > then the picture gets frosen once every second or so.
>
> I am wondering if a better approach might be to correct the rate
> mis-match all at once, rather than slowly over a long period of
> time... And to drive transmission completely from the buffer, instead
> of a cip_n/cip_d algorithm.


I=B4m afriad that will not work in the reality, as is would be very
sensitive to latancies on the IP network. But, I did an attempt
anyway, just to see if it worked, running both the sender
and reciever in the same mashine over the loopback interface.

It looked like it should work. The average number of fullpackets
looked like the source around 7499, 7500, and I got a picture
running it trough an ADVC-100, but the picture was NOT stable.
It looked something similar to when I used my "buffer overflow
protection rutine".

Now I should be transmitting at the exact same rate as my
source. It=B4s just the empty packets that have been "moved
around". But it still doesn=B4t work...

I still believe it has something todo with those *** timestamps!
Looking at the timestamps that dv1394 and your dv.out example
creates, they only use the lower 4 bits of the cycle number
and shifts that to the high 4 bits of the first SYT byte +
SYT_OFFSET. The second SYT byte is always zero.

If I look at the timestamps created by the ADVC-100 or
my DVCAM, they seems to using all 16 bits of the SYT. Could
it be that when we transmit at a fixed empty packet
interval, like the cip_n/cip_d algoritm, it=B4s okey to
only have a 4 bit resolution of the SYT field, but when I have
a variable transmission rate, I need more accurate time stamps?

I can=B4t see anything in 61883-1 or 61883-2 about that a 4 bits
resolution should be enough for timestamps. Actually I don=B4t
really understand chapter 6 of 61883-2 much at all :-) I can
read what it says but not translate that into the function that
should generate the timestamps.

If someone could help understand how to generate the timestamps
or point me to more documentation on that, I=B4d be really happy!

Btw, thanks everyone so far for all help.

Regards
      Mathias





