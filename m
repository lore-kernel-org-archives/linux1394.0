Date: Tue, 01 Apr 2025 17:12:26 +0000
From: AreYouLoco? <areyouloco@paranoici.org>
Subject: New Vendor PHY device ID: Ricoh Controller
Message-ID: <27A478E0-A18C-43DC-A490-8C8FA34E18D4@paranoici.org>
MIME-Version: 1.0
Content-Type: multipart/alternative;
 boundary=----18JL8KQNZ07WW4XSOOKXFRGEC90Z6X
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

------18JL8KQNZ07WW4XSOOKXFRGEC90Z6X
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Takashi, hi other maintainers if any,

I wanted to report another PHY device IDs. But commands failed with timeout=
. Willing to build and test in case of changes.

Its Ricoh controller integrated with OHCI controller on one chip:
FireWire (IEEE 1394): Ricoh Co Ltd R5C832 PCIe IEEE 1394 Controller (rev 04=
) [1180:e832]

Target having it is Lenovo Thinkpad T420. And other models as well.

# lsfirewirephy
timeout

$ lsfirewire -v
device fw0:
  vendor ID: 0x001f11
  model ID: 0x023901
  vendor: Linux Firewire
  model: Juju
  guid: 0x0021cc20060f508e

So its submitted to:
<https://ieee1394.docs.kernel.org/en/latest/phy.html#phy-device-ids>

Cheers=

------18JL8KQNZ07WW4XSOOKXFRGEC90Z6X
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"

<!DOCTYPE html><html><body><div dir=3D"auto">Hi Takashi, hi other maintaine=
rs if any,<br><br>I wanted to report another PHY device IDs. But commands f=
ailed with timeout. Willing to build and test in case of changes.<br><br>It=
s Ricoh controller integrated with OHCI controller on one chip:<br>FireWire=
 (IEEE 1394): Ricoh Co Ltd R5C832 PCIe IEEE 1394 Controller (rev 04) [1180:=
e832]<br><br>Target having it is Lenovo Thinkpad T420. And other models as =
well.<br><br># lsfirewirephy<br>timeout<br><br>$ lsfirewire -v<br>device fw=
0:<br>=C2=A0 vendor ID: 0x001f11<br>=C2=A0 model ID: 0x023901<br>=C2=A0 ven=
dor: Linux Firewire<br>=C2=A0 model: Juju<br>=C2=A0 guid: 0x0021cc20060f508=
e<br><br>So its submitted to:<br>&lt;<a href=3D"https://ieee1394.docs.kerne=
l.org/en/latest/phy.html#phy-device-ids">https://ieee1394.docs.kernel.org/e=
n/latest/phy.html#phy-device-ids</a>&gt;<br><br>Cheers</div></body></html>=

------18JL8KQNZ07WW4XSOOKXFRGEC90Z6X--



