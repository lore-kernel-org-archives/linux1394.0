Date: Tue, 4 Aug 2009 14:05:47 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <144499365.3765701249387547396.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1698593551.3765671249387538606.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_112892_1351976496.1249387547394"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: =?utf-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net, Jonathan Woithe <jwoithe@localhost>

------=_Part_112892_1351976496.1249387547394
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Here is the nosy output.

Regards,
Olivier

----- "Olivier Cloirec" <olivier.cloirec@free.fr> a =C3=A9crit :=20
> Hi again,=20
>=20
> I missed a detail which could have importance.=20
> When I make the following connections:=20
> PCILynx -- PCMCIA OHCI -- Audio device=20
>=20
> PCMCIA OHCI computer is running a Windows OS having the Windows driver fo=
r the audio device. I use it because it's the only way I have for connectin=
g 2 devices around OHCI under Windows.=20
>=20
> The device is usable like with PCMCIA OHCI -- Audio device.=20
> When I run nosy at turn on, I don't get any traffic (peer to peer traffic=
 I guess?) but a ROMConfig reading.=20
> Something interesting is that when one bus reset occurs, I got the follow=
ing output from nosy:=20
> 770459 phy config: set_gap_count=3D8=20
> 770942 bus reset=20
> 770944 self id: phy_id=3D01, link active, gap_count=3D8, speed=3DS400=20
> 770958 self id: phy_id=3D02, link active, gap_count=3D8, speed=3DS400, ir=
m contender, initiator=20
>=20
> Is the set_gap_count=3D8 important? Usually, I find gap_count=3D63.=20
>=20
> I hope this detail is significant. I put a detail nosy output of the powe=
ron in the next mail.=20
>=20
> Regards,=20
> Olivier=20
>=20
> -------------------------------------------------------------------------=
-----=20
> Let Crystal Reports handle the reporting - Free Crystal Reports 2008 30-D=
ay=20
> trial. Simplify your report design, integration and deployment - and focu=
s on=20
> what you do best, core application coding. Discover what's new with=20
> Crystal Reports now. http://p.sf.net/sfu/bobj-july=20
> _______________________________________________=20
> mailing list linux1394-devel@lists.sourceforge.net=20
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel=20
>=

------=_Part_112892_1351976496.1249387547394
Content-Type: application/octet-stream; name=turnon.log
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=turnon.log

PCILynx -- PCMCIA OHCI -- Audio device
PCMCIA OHCI is running a Windows OS with the audio device driver
Nosy output when turning on the device:

997940  bus reset
997944  self id: phy_id=01, link active, gap_count=63, speed=S400
997957  self id: phy_id=02, link active, gap_count=63, speed=S400, irm contender, initiator
998254  dest=0xffc0, tl=0x14, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xcf8a08dd, no ack
998401  dest=0xffc1, tl=0x15, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x3de635c1, ack_pending
198064  dest=0xffc0, tl=0x16, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xd80b7d39, no ack
478338  dest=0xffc0, tl=0x17, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xd3cbc7cb, no ack
838685  dest=0xffc0, tl=0x18, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xbe8d3485, no ack
279114  dest=0xffc0, tl=0x19, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xb54d8e77, no ack
279232  dest=0xffc0, tl=0x1a, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xa90c4161, no ack
404837  bus reset
404840  self id: phy_id=01, link active, gap_count=63, speed=S400, initiator
404854  self id: phy_id=02, link active, gap_count=63, speed=S400, irm contender
405034  dest=0xffc0, tl=0x1b, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xa2ccfb93, no ack
405174  dest=0xffc1, tl=0x1c, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x682358a3, ack_pending
415591  dest=0xffc1, tl=0x1d, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000404, crc=0x70e7948d, ack_pending
426199  dest=0xffc1, tl=0x1e, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000408, crc=0x59aac0ff, ack_pending
436671  dest=0xffc1, tl=0x1f, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000040c, crc=0x416e0cd1, ack_pending
449517  dest=0xffc1, tl=0x20, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000410, crc=0x95e8535c, ack_pending
460144  dest=0xffc1, tl=0x21, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000414, crc=0x8d2c9f72, ack_pending
470550  dest=0xffc1, tl=0x22, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000418, crc=0xa461cb00, ack_pending
483246  dest=0xffc1, tl=0x23, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000041c, crc=0xbca5072e, ack_pending
493795  dest=0xffc1, tl=0x24, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000420, crc=0x6ed8d504, ack_pending
504391  dest=0xffc1, tl=0x25, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000424, crc=0x761c192a, ack_pending
605304  dest=0xffc0, tl=0x26, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x18d691ee, no ack
885432  dest=0xffc0, tl=0x27, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x13162b1c, no ack
245781  dest=0xffc0, tl=0x28, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x7e50d852, no ack
686342  dest=0xffc0, tl=0x29, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x759062a0, no ack
686470  dest=0xffc0, tl=0x2a, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x69d1adb6, no ack
886546  dest=0xffc0, tl=0x2b, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x62111744, no ack
166810  dest=0xffc0, tl=0x2c, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x5152339a, no ack
527166  dest=0xffc0, tl=0x2d, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x5a928968, no ack
967592  dest=0xffc0, tl=0x2e, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x46d3467e, no ack
967999  dest=0xffc1, tl=0x2f, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000428, crc=0x0a94203a, ack_pending
974197  dest=0xffc1, tl=0x30, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000042c, crc=0xc8dd0a88, ack_pending
984528  dest=0xffc1, tl=0x31, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000430, crc=0xba00f06e, ack_pending
995101  dest=0xffc1, tl=0x32, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000434, crc=0xb54549a4, ack_pending
  7250  dest=0xffc1, tl=0x33, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000438, crc=0x8b896832, ack_pending
 17558  dest=0xffc1, tl=0x34, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000043c, crc=0xabce3a30, ack_pending
 27736  dest=0xffc1, tl=0x35, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000440, crc=0x75b60641, ack_pending
 40132  dest=0xffc1, tl=0x36, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000444, crc=0x7af3bf8b, ack_pending
 50293  dest=0xffc1, tl=0x37, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000448, crc=0x443f9e1d, ack_pending
 60612  dest=0xffc1, tl=0x38, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000044c, crc=0x3a7d1b8f, ack_pending
 70786  dest=0xffc1, tl=0x39, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000450, crc=0x48a0e169, ack_pending
 83350  dest=0xffc1, tl=0x3a, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000454, crc=0x47e558a3, ack_pending
 93656  dest=0xffc1, tl=0x3b, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000458, crc=0x79297935, ack_pending
103815  dest=0xffc1, tl=0x3c, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000045c, crc=0x596e2b37, ack_pending
116353  dest=0xffc1, tl=0x3d, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000460, crc=0xb3906731, ack_pending
126527  dest=0xffc1, tl=0x3e, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000464, crc=0xbcd5defb, ack_pending
137000  dest=0xffc1, tl=0x3f, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000468, crc=0x8219ff6d, ack_pending
147487  dest=0xffc1, tl=0x00, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000046c, crc=0x3c869628, ack_pending
160172  dest=0xffc1, tl=0x01, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000470, crc=0x4e5b6cce, ack_pending
170746  dest=0xffc1, tl=0x02, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000474, crc=0x411ed504, ack_pending
181202  phy config: set_gap_count=8
181682  bus reset
181685  self id: phy_id=01, link active, gap_count=8, speed=S400
181698  self id: phy_id=02, link active, gap_count=8, speed=S400, irm contender, initiator
181824  dest=0xffc0, tl=0x03, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x40c28323, no ack
181839  dest=0xffc1, tl=0x04, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x8a2d2013, ack_pending
193755  dest=0xffc1, tl=0x05, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000404, crc=0x92e9ec3d, ack_pending
206298  dest=0xffc1, tl=0x06, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000408, crc=0xbba4b84f, ack_pending
216598  dest=0xffc1, tl=0x07, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000040c, crc=0xa3607461, ack_pending
226775  dest=0xffc1, tl=0x08, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000410, crc=0xb73bc73b, ack_pending
239299  dest=0xffc1, tl=0x09, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000414, crc=0xafff0b15, ack_pending
249488  dest=0xffc1, tl=0x0a, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000418, crc=0x86b25f67, ack_pending
259785  dest=0xffc1, tl=0x0b, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff000041c, crc=0x9e769349, ack_pending
269973  dest=0xffc1, tl=0x0c, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000420, crc=0x4c0b4163, ack_pending
282372  dest=0xffc1, tl=0x0d, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000424, crc=0x54cf8d4d, ack_pending
381650  dest=0xffc0, tl=0x0e, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x3a050589, no ack
661924  dest=0xffc0, tl=0x0f, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0x31c5bf7b, no ack
 22144  dest=0xffc0, tl=0x10, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xe088e315, no ack
462702  dest=0xffc0, tl=0x11, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xeb4859e7, no ack
462786  dest=0xffc0, tl=0x12, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xf70996f1, no ack
662899  dest=0xffc0, tl=0x13, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xfcc92c03, no ack
943171  dest=0xffc0, tl=0x14, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xcf8a08dd, no ack
303521  dest=0xffc0, tl=0x15, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xc44ab22f, no ack
743949  dest=0xffc0, tl=0x16, retry_x, read_quadlet_request, pri=0x0, src=0xffc2, offs=0xfffff0000400, crc=0xd80b7d39, no ack

------=_Part_112892_1351976496.1249387547394--



