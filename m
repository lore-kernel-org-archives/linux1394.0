From: Torgrim Gjelsvik <Torgrim.Gjelsvik@sintef.no>
Date: Wed, 27 May 2009 14:15:13 +0200
Subject: firewire_ohci: Register access failure - please notify
	linux1394-devel@lists.sf.net
Message-ID: <DEF08414E46E2242AD5261EC4030D11612A22225DC@SINTEFEXMBX01.sintef.no>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: "'linux1394-devel@lists.sf.net'" <linux1394-devel@lists.sf.net>

Hi,

I am debugging an embedded hardware platform based on a Kontron COMexpress =
module on a self-designed carrierboard, and have problems with a Texas Inst=
ruments PCI OHCI firewirecontroller.

On boot I get this sequence of events: (Fedora 10)
May 27 02:09:07 localhost kernel: firewire_ohci 0000:01:04.0: PCI INT A -> =
GSI 16 (level, low) -> IRQ 16
May 27 02:09:07 localhost kernel: firewire_ohci: Register access failure - =
please notify linux1394-devel@lists.sf.net
May 27 02:09:07 localhost kernel: firewire_ohci: Register access failure - =
please notify linux1394-devel@lists.sf.net
May 27 02:09:07 localhost kernel: firewire_ohci: Added fw-ohci device 0000:=
01:04.0, OHCI version 1.10
May 27 02:09:07 localhost kernel: firewire_ohci: Register access failure - =
please notify linux1394-devel@lists.sf.net

There is every chance that there is a hardware or configuration error....
Can anyone share some light on what accesses are going wrong?
Could the trouble lie within shared interrupts?

Best regards,
Torgrim Gjelsvik


SINTEF IKT
O.S. Bragstads plass 2
7465 Trondheim, Norway
phone: +47 7359 1416, fax: +47 7359 1039 http://www.sintef.no/
=20
