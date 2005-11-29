From: Matthias Haenel <mhaenel@baumeroptronic.de>
Subject: Re: Fwd: Dropped ISO Packets
References: <CEDAB32C-F6D3-4B3B-AB9A-6A4B0194D1C7@cs.yorku.ca> <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca>
In-Reply-To: <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca>
MIME-Version: 1.0
Message-Id: <200511300835.12335.mhaenel@baumeroptronic.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 23:34:03 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net

Hi Andrew,

> Yes, I understand why it would drop the packets, however this causes
> ...
> On my other PC, it works perfectly but it seems to only have this
> problem on my SlimPRO board.  I'm using the onboard firewire (since
> there are no PCI slots on the board) which is why I can't just change
> the PCI slot.
Maybe it's enough to use a firewire board with another ohci chipset. I do=20
prefer "Agere" chipset through to the bigger count of the isochronous recei=
ve=20
fifo ( one has 8  - and "Agere FW323 06" can handle up to 8 simultaious dma=
=20
channels ).=20

> It seems that the VGA controller, one of the uhci usb's and the 1394
> device are all on the same interrupt.
Yes, probably that is the main reason for your problem.

best regards
Matthias
_________________________________
 =A0
=A0Dipl.-Inf. Matthias H=E4nel
=A0Internet: www.baumeroptronic.de



