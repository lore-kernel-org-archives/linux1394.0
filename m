Date: Sat, 1 Aug 2009 16:12:38 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <785005536.3424961249135958598.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <1612126388.3424941249135953828.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_102694_595131476.1249135958594"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

------=_Part_102694_595131476.1249135958594
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

I forgot the two files I got with FFADO test utils.=20

Regards,=20
Olivier=20


----- "Olivier Cloirec" <olivier.cloirec@free.fr> a =C3=A9crit :=20
> Hi Jonathan,=20
>=20
> Thanks for your answer and sorry for the lack of informations, it has bee=
n a long since I post to a list!=20
>=20
> Actually, I want to scan the device protocol (async) and develop a driver=
 based on FFADO.=20
> I'm working with last SVN tree version of FFADO.=20
>=20
> 1) the device is an Hercules 16/12 FW with vendorid =3D 0x000008D3, model=
id =3D 0x00010001=20
> http://www.tomshardware.com/reviews/hercules-16,975.html=20
> It works on Windows XP and Vista with the driver version 5.3.4.9 WHQL.=20
>=20
> 2) I'm running a 2.6.26-gentoo-r2 kernel. I haven't tried with another ve=
rsion right now.=20
>=20
> 3) I'm running the last nosy git tree version as found on http://cgit.fre=
edesktop.org/~krh/nosy/tree/=20
>=20
> 4) the topography is the same as you suggested i.e.=20
> Audio device ------- PCILynx ------- Other PC=20
>=20
> I also tried basic test on ffado with a PCI OHCI card on the same PC wher=
e PCILynx is installed:=20
> Audio device ------- PCILynx ------- OHCI=20
> When I run ffado-svn/libffado/tests/ffado-test Discover (for looking at a=
 device) I get no info (see attached discover.txt).=20
>=20
> When I'm running the same test with the following direct plugging:=20
> Audio device ------- OHCI=20
> It successes and give me informations belonging to my audio device (see d=
iscover2.txt)=20
>=20
> Also, when I use this topography:=20
> Audio device ------- OHCI ------- Other PC=20
> I'm able to use the sound device with "Other PC" as if it were "Audio dev=
ice ------- Other PC" and I'm also able to capture ISO streaming packets wi=
th dumpiso (I have a good knowledge of the streaming protocol used by the d=
evice now).=20
>=20
> I got the following sheets dealing with PCILynx/PCILynx-2 chipset:=20
> http://www.eetindia.co.in/ARTICLES/2001APR/2001APR25_NTEK_CT_AN2.PDF?SOUR=
CES=3DDOWNLOAD=20
> http://www.eetindia.co.in/ARTICLES/2001APR/2001APR25_NTEK_CT_AN.PDF?SOURC=
ES=3DDOWNLOAD=20
> In the second one, there is a Changelog (p. 135). To my mind, snooping mo=
de is OK with TSB12LV21A.=20
> The only significant difference is the FIFO size.=20
>=20
> Thanks again for your help, tell me if you need more infos.=20
> I prefer Cc the list unless you got a better place (list/forum?) to talk =
about (may be it would be useful for someone else.=20
>=20
> Regards,=20
> Olivier=20
>=20
>=20
> ----- "Jonathan Woithe" <jwoithe@localhost> a =C3=A9crit :=20
> > Hi Olivier=20
> >=20
> > > I have just bought an old PCILynx device for using with nosy. It's a=
=20
> > > Solectron brand one with a chipset TSB12LV21APGF (so a TSB12LV21A I=20
> > > think?), not a TSB12LV21B. I got some issue with scanning. When I put=
=20
> > > this card between a host computer (Windows OS) and my firewire camcor=
der,=20
> > > I can grab a lot of traffic (Read/Write request/response).=20
> >=20
> > Ok, that seems to be behaving as expected. Furthermore, as far as nosy =
is=20
> > concerned I'm not sure there's a whole lot of difference between the PC=
ILynx=20
> > and the PCILynx v2. However, I haven't compared the datasheets in a who=
le=20
> > lot of detail though and I could be missing something.=20
> >=20
> > That said, the fact that you're seeing packets tends to suggest that th=
ings=20
> > are working.=20
> >=20
> > > When I replace my cam with a firewire sound device, there are Read=20
> > > resquests but no response. The traffic seems to be blocked and the Wi=
ndows=20
> > > driver doesn't detect the device. I was wondering if this is due to t=
he=20
> > > chipset? Has anyone got success with one of these?=20
> >=20
> > To make any specific comments I'm going to need a bit more information.=
=20
> >=20
> > 1) Which firewire audio device are you using?=20
> >=20
> > 2) What kernel version are you running?=20
> >=20
> > 3) Which nosy version are you using?=20
> >=20
> > 4) How exactly have you got the firewire bus wired?=20
> >=20
> > In regard to 4, the most reliable topography to use is as follows:=20
> >=20
> > Audio device ------- PCILynx ------- Other PC=20
> >=20
> > That is, you use two ports on the PCILynx card - one does to your audio=
=20
> > device while the other goes to the other PC (from your email I *think* =
this=20
> > is what you've done, but it pays to make sure). I have personally used =
this=20
> > setup with a few different firewire audio devices with great success in=
=20
> > connection with my work on FFADO (www.ffado.org). Admittedly this was w=
ith=20
> > a "v2" PCILynx but I doubt there's anything about the original version =
which=20
> > would stop this working.=20
> >=20
> > The fact that your PCILynx setup works with your camcorder suggests to =
me=20
> > that the basic setup is ok. I can't see any immediate reason why things=
=20
> > would stop working when you have an audio device plugged in instead. Ma=
ybe=20
> > the device is expecting bus power and isn't getting it, or something el=
se=20
> > even more obscure. Hopefully with the additional information requested =
we=20
> > can work through the possibilities and get things working for you.=20
> >=20
> > Since this topic is a little off-topic for the ieee1394 list you might =
like=20
> > to follow up with me privately on this.=20
> >=20
> > Regards=20
> > jonathan=20
> >=20
> > PS: depending on what audio device you have, the FFADO project may alre=
ady=20
> > support it. Have you had a look at www.ffado.org?=20
> >=

------=_Part_102694_595131476.1249135958594
Content-Type: text/plain; name=discover.txt
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=discover.txt

01838357913: =1B[31mWarning (ieee1394service.cpp)[ 375] initialize: Could n=
ot set SPLIT_TIMEOUT to min requested (1000000)
=1B[0m01838359352: =1B[31mWarning (ieee1394service.cpp)[ 379] initialize: S=
et SPLIT_TIMEOUT to min requested (1000000) did not succeed
=1B[0m01838364128: Debug (devicemanager.cpp)[ 358] discover: Starting disco=
very...
01839106857: =1B[31mError (configrom.cpp)[ 150] initialize: Could not parse=
 config rom of node 0 on port 0
=1B[0m01839106998: Debug (devicemanager.cpp)[ 402] discover: Could not read=
 config rom from device (node id 0). Skip device discovering for this node
01839130855: =1B[31mError (configrom.cpp)[ 150] initialize: Could not parse=
 config rom of node 1 on port 0
=1B[0m01839130951: Debug (devicemanager.cpp)[ 402] discover: Could not read=
 config rom from device (node id 1). Skip device discovering for this node
01839874882: =1B[31mError (configrom.cpp)[ 150] initialize: Could not parse=
 config rom of node 0 on port 0
=1B[0m01839874995: Debug (devicemanager.cpp)[ 577] discover: Could not read=
 config rom from device (node id 0). Skip device discovering for this node
01839898889: =1B[31mError (configrom.cpp)[ 150] initialize: Could not parse=
 config rom of node 1 on port 0
=1B[0m01839898985: Debug (devicemanager.cpp)[ 577] discover: Could not read=
 config rom from device (node id 1). Skip device discovering for this node
01839899044: Debug (devicemanager.cpp)[ 665] discover: Discovery finished..=
.
01839899100: Debug (devicemanager.cpp)[1170] showDeviceInfo: =3D=3D=3D=3D=
=3D Device Manager =3D=3D=3D=3D=3D
01839899146: Debug (Element.cpp)[ 121] show: Element DeviceManager
01839899205: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 S=
ervice  0 ---
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
no message buffer overruns

------=_Part_102694_595131476.1249135958594
Content-Type: text/plain; name=discover2.txt
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment; filename=discover2.txt

01748988214: =1B[31mWarning (ieee1394service.cpp)[ 375] initialize: Could n=
ot set SPLIT_TIMEOUT to min requested (1000000)
=1B[0m01748989634: =1B[31mWarning (ieee1394service.cpp)[ 379] initialize: S=
et SPLIT_TIMEOUT to min requested (1000000) did not succeed
=1B[0m01748992441: Debug (devicemanager.cpp)[ 358] discover: Starting disco=
very...
01749611483: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
01749611664: Debug (Configuration.cpp)[ 185] showSetting:     vendorid =3D =
2259 (0x000008D3)
01749611725: Debug (Configuration.cpp)[ 185] showSetting:     modelid =3D 6=
5537 (0x00010001)
01749611795: Debug (Configuration.cpp)[ 209] showSetting:     vendorname =
=3D Hercules
01749611842: Debug (Configuration.cpp)[ 209] showSetting:     modelname =3D=
 16/12 FW
01749611902: Debug (Configuration.cpp)[ 185] showSetting:     driver =3D 0 =
(0x00000000)
01749612149: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
01749612223: Debug (Configuration.cpp)[ 185] showSetting:     vendorid =3D =
2259 (0x000008D3)
01749612278: Debug (Configuration.cpp)[ 185] showSetting:     modelid =3D 6=
5537 (0x00010001)
01749612329: Debug (Configuration.cpp)[ 209] showSetting:     vendorname =
=3D Hercules
01749612370: Debug (Configuration.cpp)[ 209] showSetting:     modelname =3D=
 16/12 FW
01749612428: Debug (Configuration.cpp)[ 185] showSetting:     driver =3D 0 =
(0x00000000)
01749612645: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
01749612717: Debug (Configuration.cpp)[ 185] showSetting:     vendorid =3D =
2259 (0x000008D3)
01749612772: Debug (Configuration.cpp)[ 185] showSetting:     modelid =3D 6=
5537 (0x00010001)
01749612822: Debug (Configuration.cpp)[ 209] showSetting:     vendorname =
=3D Hercules
01749612863: Debug (Configuration.cpp)[ 209] showSetting:     modelname =3D=
 16/12 FW
01749612918: Debug (Configuration.cpp)[ 185] showSetting:     driver =3D 0 =
(0x00000000)
01749613134: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
01749613209: Debug (Configuration.cpp)[ 185] showSetting:     vendorid =3D =
2259 (0x000008D3)
01749613263: Debug (Configuration.cpp)[ 185] showSetting:     modelid =3D 6=
5537 (0x00010001)
01749613316: Debug (Configuration.cpp)[ 209] showSetting:     vendorname =
=3D Hercules
01749613357: Debug (Configuration.cpp)[ 209] showSetting:     modelname =3D=
 16/12 FW
01749613414: Debug (Configuration.cpp)[ 185] showSetting:     driver =3D 0 =
(0x00000000)
01749613637: Debug (Configuration.cpp)[ 163] showSetting:   Group: (null)
01749613710: Debug (Configuration.cpp)[ 185] showSetting:     vendorid =3D =
2259 (0x000008D3)
01749613764: Debug (Configuration.cpp)[ 185] showSetting:     modelid =3D 6=
5537 (0x00010001)
01749613815: Debug (Configuration.cpp)[ 209] showSetting:     vendorname =
=3D Hercules
01749613857: Debug (Configuration.cpp)[ 209] showSetting:     modelname =3D=
 16/12 FW
01749613915: Debug (Configuration.cpp)[ 185] showSetting:     driver =3D 0 =
(0x00000000)
01749627173: =1B[31mError (ieee1394service.cpp)[ 750] doFcpTransaction: FCP=
 transaction didn't succeed in 2 tries
=1B[0m01749627275: =1B[31mWarning (ieee1394service.cpp)[ 725] transactionBl=
ock: FCP transaction failed
=1B[0m01749627335: =1B[31mError (bebob_avdevice.cpp)[  96] probe: Number of=
 channels command failed
=1B[0m01749635152: =1B[31mError (ieee1394service.cpp)[ 750] doFcpTransactio=
n: FCP transaction didn't succeed in 2 tries
=1B[0m01749635204: =1B[31mWarning (ieee1394service.cpp)[ 725] transactionBl=
ock: FCP transaction failed
=1B[0m01749643152: =1B[31mError (ieee1394service.cpp)[ 750] doFcpTransactio=
n: FCP transaction didn't succeed in 2 tries
=1B[0m01749643200: =1B[31mWarning (ieee1394service.cpp)[ 725] transactionBl=
ock: FCP transaction failed
=1B[0m01749643255: =1B[31mError (avc_avdevice.cpp)[  88] probe: Subunit inf=
o command failed
=1B[0m01749643317: Debug (devicemanager.cpp)[ 665] discover: Discovery fini=
shed...
01749643381: Debug (devicemanager.cpp)[1170] showDeviceInfo: =3D=3D=3D=3D=
=3D Device Manager =3D=3D=3D=3D=3D
01749643424: Debug (Element.cpp)[ 121] show: Element DeviceManager
01749643468: Debug (devicemanager.cpp)[1178] showDeviceInfo: --- IEEE1394 S=
ervice  0 ---
Iso handler info:
Dumping IsoHandlerManager Stream handler information...
 State: 2
no message buffer overruns

------=_Part_102694_595131476.1249135958594--



