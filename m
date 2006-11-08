Message-ID: <B24387D33D980A478A2BE113479D3D46C2D284@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: RE: old-style isochronous interfaces of raw1394 and ohci1394
Date: Wed, 8 Nov 2006 15:52:22 +0100 
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: "'damien@douxchamps.net'" <damien@douxchamps.net>

Hi Stefan,

> Questions:
> - Is it necessary to delay this once more?
> - If yes, until when? And should it be "Who: Dan Dennedy" then?
I don't think so.

> - Does pcilynx support the rawiso interface?
IMHO, it does support rawiso for "noisy".

> - How do dv1394 and video1394 deal with ohci1394? Are they using
>   rawiso or am I beyond optimistic? In other words, are there
>   possibilities to yank duplicate functionality out of ohci1394?
video1394 uses the DMA interface. Actually, the implementation of=20
libdc1394 still includes both raw1394 iso support and video1394 iso=20
support. That's why "Damien Douxchamps" must state if it is needed
anyway.
In my opinion isochronous transfer just makes sense to provide better
performance through usage of OHCI-DMA capabilities. In other words
the raw1394-copy-isochronous transfer seems to me a bit odd.

regards
Matthias
_________________________________=20

Matthias H=E4nel
Softwareentwickler / software engineer
Baumer Optronic GmbH, Badstrasse 30
Internet: www.baumeroptronic.de=20



