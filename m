Subject: Minimize the latancy of DVTS
Message-ID: <OF1BC5E6C8.5A637894-ONC1256CBC.0051FAE1@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 28 07:46:10 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I=B4m using DVTS (www.sfc.wide.ad.jp/DVTS) for high-quality video
conferances.
The original version written by Akimichi Ogawa used video1394 for
transmission
on the IEEE1394 interface. The receiving side used two processes, one that
recieved IP packets and stored them in a buffer, and another that monitored
that buffer, and if there was a frame ready, it sent it via via video1394.

For some reason this didn=B4t work well with all DV equipment, so I rewrote
dvrecv (the app that is running on the receiving side) to use dv1394 for
transmission instead. But I was lazy and simply changed the rutine that
sent the packets to video1394, to store them in the dv1394 buffer instead.

This has worked great, but I=B4m not satisfied with the latancy. I esimate
the from that I play the DV stream on one side until it=B4s recieved on the
other side to 200-300ms, which in a to-way communication creates an really
anoying echo after about 500ms.

So, I want to make this latancy as small as possible. I=B4m thinking to who
ways to achive this.

1) The easy way. Just rewrite dvrecv so it stores the IP packets directly
in the dv1394 buffer instead of another buffer before.

2) Skip the whole frame-oriented model, and just use a buffer with a
minimum required amount of CIP packets within it.


If I go with 2), which is the best way to transmit these packets to the
IEEE1394 interface then? Should I try the new RAWISO API?

If I also transmit the empty CIP packets over IP to the other mashine, and
simply sends them out in the same way as I recieved them, will I get the
timing right then, or is it better to let the recieving mashine reinsert
empty
packets where it=B4s apropriate?

Is there a new version of dv1394 that uses the new generic ISO API, that
I could base my code on?

Any other thoughts?

Best Regards
Mathias Sundman





