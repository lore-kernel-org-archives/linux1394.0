Subject: Re: Minimize the latancy of DVTS
Message-ID: <OFB484A6CA.FE5689ED-ONC1256CD9.0003A5CB@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Feb 25 17:22:29 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> > Now, what bugs me is, that I don=B4t stay in the middle of my
> > buffer. Either it starts to overflow or underflow. The only
> > reason for this, as I can think of, would be that the frequency
> > of the two busses are not exacly the same.
>
> Hmm, this is interesting. Well, if the incoming transmission rate does
> not match the outgoing transmission rate, you will have to deconstruct
> the DV stream and re-packetize it yourself... Strip the empty packets
> out of the incoming stream. Keep a buffer of the raw DV packets (plus
> CIP headers), and trasmit them at the proper rate (inserting empty
> packets and adjusting the CIP headers as necessary).

That=B4s exactly what I do now. After some more trouble-shouting I=B4ve
found that the reason why my buffer drifts away from the middle, was
not because of "unsynchronised crystals". The DV source I=B4m using
(Sony DVCAM DSR-PD150P or Canopus ADVC-100) is not transmitting
exactly 7500 packets of data per 8000 cycles. About every third second
it transmitts either 7499, 7498 or 7501 "data-carrying" packets.
The rest is empty packets ofcource. When I=B4ve recieved theese
packets at the other end, I transmit them with a fixed rate of
empty packets, giving exactly 7500 packets / second.

So, as I have a diffrent data rate as source than what I transmit,
it=B4s quite obvious that my buffer drifts away.

As an attempt to solve this I made a rutine that checks the
status of the buffer and if it starts to drift away, I
either send one more or less datapacket between 2 empty packets
once every frame, until the buffer is back in the middle.

The adjustment I make to protect against underflow seems to
work fine, but if I=B4m about to overflow and increases
the distance between the empty packets, once every frame,
then the picture gets frosen once every second or so.

To make sure that I hadn=B4t done anything else wrong, I took
your, Dan, dvout.c example, and made the same simple
modification to it, so it once every frame changes cip_d. That
gave me the exact same result, changing cip_d to 15 once
every frame works, but if I change it to 17, then it doesn=B4t
work.

WHY?! Is what I=B4m trying to do not supposed to work, or am I doing
something wrong? The first thing I can think of is the timestamp.
Do I have to handle that any diffrent when I mess with the empty
packets?

Any other suggestions on how to solve the problem? Ofcource I
could buffer compleate frames and either resend the same
frame twice or skip a frame to adjust the buffer, but I don=B4t
feel that I should have to solve it that way!

Regards
Mathias Sundman





