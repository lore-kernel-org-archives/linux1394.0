Subject: RE: Minimize the latancy of DVTS
Message-ID: <OFC2A8EAEE.B470395E-ONC1256CDA.00816106@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 27 16:03:06 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Dan Dennedy <dan@dennedy.org>, Steve Kinneberg <kberg@pobox.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>, Mark Knecht <mknecht@controlnet.com>

Hi all,

I=B4ve given up using on using raw1394 for transmission from my dvts-clone,
for now atleast. I just couldn=B4t get it right when I changed the empty
packet timing. Sad, but I don=B4t have time struggeling with it more right
now. Atleast, I got a really interesting discussion started :-)

Anyway, I went back using dv1394 instead, and that had it=B4s benefits. Now
I got the mmaped API I missed in raw1394, so I got one memcpy less, which
made the cpu usage go down to halv, compared to using raw1394, that=B4s nic=
e.

But, now I have 2 new problems, one small and one big!

1, The small: How can I get notified of bus resets in dv1394. In dvts, I
had my own buffer, and drived dv1394 by using POLL, and if POLL timed out,
I assumed a bus reset had occured, so I restarted the transmission. Now
I drive the program only by SELECTing on the IP socket, so I don=B4t have
a timeout on dv1394. The only thing that seems to happend upon a bus reset
is that dropped_frames is increased. In other applications, it might be
okay to restart the transmission every time it sees a dropped frame, but
in my case I can have dropped frames anyway, and don=B4t want to reset the
transmission just because of that.

Is there any other way to get notified of a bus reset when using dv1394?
It would have been nice if I could assign a bus reset handler, like in
raw1394.


2, The big: All to often when a bus reset occurs I seem to get stuck in
"In Bus Reset" state. Sometimes it=B4s enough to issue a new bus reset, by
pulling out or in a cable, but sometimes I have to remove the ieee1394
modules and add them again to get it working.

It does only seem to happen when I have dv transmission running. It
happens  both when using raw1394 and dv1394.

I saw Dan D mentioning something about this in a recent post. Is this
a known problem? I can=B4t recall this happening when I was using 2.4.19,
and dv1394 was brand new.

I=B4m using kernel 2.5.59 with ieee1394 rev758.

Regards
      Mathias





