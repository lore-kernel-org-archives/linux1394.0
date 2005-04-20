Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: RE: memory mapped I/O / DMA for ISO streams
Message-ID: <C9A1B02029670844947B59B973D692D9793467@FRQWOLEX01.frequentis.frq>
From: "ACHTER Lucien" <Lucien.ACHTER@frequentis.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 20 07:03:11 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

=20

-----Original Message-----
From: linux1394-devel-admin@lists.sourceforge.net
[mailto:linux1394-devel-admin@lists.sourceforge.net] On Behalf Of Dan Denne=
dy
Sent: Dienstag, 19. April 2005 22:22
To: Pieter Palmers
Cc: Linux1394-Devel
Subject: Re: memory mapped I/O / DMA for ISO streams

> The output rate is controlled by the iso data rate (S100, S200, or S400),
the packet size, and empty packets. > > This is all encapsulated with
libiec61883.=20

How can i set the iso transfer speed to S800 for 1394b nodes ?
There's no define for it in raw1394.h, although the low level modules suppo=
rt
S800.
Can i simply use 0x03 (=3DS800) ?






