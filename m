Subject: Re: Minimize the latancy of DVTS
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <OFE8E3671A.A930B530-ONC1256CD9.00488BF2@guardianit.se>
References: <OFE8E3671A.A930B530-ONC1256CD9.00488BF2@guardianit.se>
Message-Id: <1046279403.12562.494.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 09:56:23 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mathias Sundman <Mathias.Sundman@sungard.se>
Cc: Dan Maas <dmaas@maasdigital.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 09:01, Mathias Sundman wrote:

> I still believe it has something todo with those *** timestamps!
> Looking at the timestamps that dv1394 and your dv.out example
> creates, they only use the lower 4 bits of the cycle number
> and shifts that to the high 4 bits of the first SYT byte +
> SYT_OFFSET. The second SYT byte is always zero.

You need to understand that the cycle timer register is a 32 bit value
that contains 7 bits of cycle seconds, 13 bits of cycle count (8khz),
and 12 bits of *cycle offset*. cycle offset is not the same as SYT
offset. The spec says the CIP header timestamp contains the lower 4 bits
of the current cycle count and cycle offset plus the SYT offset. If you
look at video1394, you will see that it expects a large number for SYT
offset expressed in cycle offset units, and it overflows thereby
incrementing cycle count. On the other hand, dv1394 and dvout.c do not.
They expect SYT offset expressed in cycle count units, and always leave
the cycle offset portion set to 0.

I was shocked to see this when I first analysed the difference; however,
dv1394 works better at transmission than the userspace + video1394
approach! I have equipment that does not work at all with video1394 and
works quite nicely with dv1394. IEC 61883-2 says that SYT is the
anticipated cycle count at the destination, and it is "somewhere"
between 2 and 3 cycle counts. This means, there is some inherent
ambiguity. Consequently, my belief is that cycle offset is so sensitive
that leaving it at 0 is fine. dv1394 and rawiso have a good technique
for minimizing the latency between when cycle time is read from OHCI,
computed into SYT, and queued for transmission.

>=20
> If I look at the timestamps created by the ADVC-100 or
> my DVCAM, they seems to using all 16 bits of the SYT. Could

This is because they use some hardware clock and not pure software to
drive this.

> it be that when we transmit at a fixed empty packet
> interval, like the cip_n/cip_d algoritm, it=B4s okey to
> only have a 4 bit resolution of the SYT field, but when I have
> a variable transmission rate, I need more accurate time stamps?
>=20
> I can=B4t see anything in 61883-1 or 61883-2 about that a 4 bits
> resolution should be enough for timestamps. Actually I don=B4t

IEC 61883-1 says it is the lower 16 bits of the cycle time register,
which given my explanation of the fields of this register above offers
only 4 bits from cycle *count*.

> really understand chapter 6 of 61883-2 much at all :-) I can

Depends on whether you know French or English and which page you are
reading ;-)

> read what it says but not translate that into the function that
> should generate the timestamps.
>=20
> If someone could help understand how to generate the timestamps
> or point me to more documentation on that, I=B4d be really happy!

Here is a very good document:
http://sourceforge.net/docman/display_doc.php?docid=3D2701&group_id=3D2252







