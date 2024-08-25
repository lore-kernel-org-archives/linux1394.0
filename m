MIME-Version: 1.0
From: Andrew Ferguson <andrewferguson500@gmail.com>
Date: Sun, 25 Aug 2024 21:31:40 +0100
Message-ID: <CAFvb365w5QXB8kGizFjytkg+Ag_bY_SB5B3LhHx2wSt7dtL1TQ@mail.gmail.com>
Subject: Bug report: Mac Target Disk Mode not working in some cases
Content-Type: multipart/alternative; boundary="000000000000fc0216062087e5ae"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--000000000000fc0216062087e5ae
Content-Type: text/plain; charset="UTF-8"

Hello,

I firstly wanted to thank the maintainers for working on the ieee1394
system for Linux. It's great to see continuing support for firewire in
Linux.

I have encountered a bug in that some Macs are not detected in Linux, when
the Mac is being used in "Target Disk Mode". For those unfamiliar, Target
Disk Mode boots an older (firewire-compatible) Mac in a mode where
connecting it to another computer via firewire causes the Mac to appear as
an external firewire hard drive. See the Wikipedia article
<https://en.wikipedia.org/wiki/Target_Disk_Mode> for more information. To
be clear, I am not trying to run the Linux1394 system on an older Mac; I am
trying to connect a Mac in Target Disk Mode to a regular PC running Linux
over firewire. The Mac should appear as an external firewire hard drive. On
some Mac models, it works just fine. However on other models, it doesn't
work. If I connect one of these non-working models to a Mac running OS X,
it does work, so it does appear to be an issue with Linux1394.

Mac models that work:
Macbook Pro late 2008
iMac G4

Mac models that do not work:
iBook G4
Powerbook G4

I have access to more Mac models to test if necessary - the benefits of
hoarding old electronics!

If the maintainers are interested in investigating this issue, what sort of
debugging information can I provide? There's only a few lines in dmesg that
to my eyes look useful ("sbp_scsi_abort" is one) but I can provide full
dmesg output if helpful. I have a number of different Firewire PCI / PCIe
cards I can use, including one that should be able to run the "nosy"
ieee1394 packet sniffer (although I have no clue how to set that up!).

Many thanks, and kind regards,
Andrew

--000000000000fc0216062087e5ae
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"

<div dir=3D"ltr">Hello,<div><br></div><div>I firstly wanted to thank the ma=
intainers for working on the ieee1394 system for Linux. It&#39;s great to s=
ee continuing support for firewire in Linux.</div><div><br></div><div>I hav=
e encountered a bug in that some Macs are not detected in Linux, when the M=
ac is being used in &quot;Target Disk Mode&quot;. For those unfamiliar, Tar=
get Disk Mode boots an older (firewire-compatible) Mac in a mode where conn=
ecting it to another computer via firewire causes the Mac to appear as an e=
xternal firewire hard drive. See the <a href=3D"https://en.wikipedia.org/wi=
ki/Target_Disk_Mode">Wikipedia article</a> for more information. To be clea=
r, I am not trying to run the Linux1394 system on an older Mac; I am trying=
 to connect a Mac in Target Disk Mode to a regular PC running Linux over fi=
rewire. The Mac should appear as an external firewire hard drive. On some M=
ac models, it works just fine. However on other models, it doesn&#39;t work=
. If I connect one of these non-working models to a Mac running OS X, it do=
es work, so it does appear to be an issue with Linux1394.</div><div><br></d=
iv><div>Mac models that work:</div><div>Macbook Pro late 2008</div><div>iMa=
c G4</div><div><br></div><div>Mac models that do not work:</div><div>iBook =
G4</div><div>Powerbook G4</div><div><br></div><div>I have access to more Ma=
c models to test if necessary - the benefits of hoarding old electronics!</=
div><div><br></div><div>If the maintainers are interested in investigating =
this issue, what sort of debugging information can I provide? There&#39;s o=
nly a few lines in dmesg that to my eyes look useful (&quot;sbp_scsi_abort&=
quot; is one) but I can provide full dmesg output if helpful. I have a numb=
er of different Firewire PCI / PCIe cards I can use, including one that sho=
uld be able to run the &quot;nosy&quot; ieee1394 packet sniffer (although I=
 have no clue how to set that up!).</div><div><br></div><div>Many thanks, a=
nd kind regards,</div><div>Andrew</div></div>

--000000000000fc0216062087e5ae--



