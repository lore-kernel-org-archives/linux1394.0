Date: Sat, 1 Aug 2009 16:07:35 +0200 (CEST)
From: Olivier Cloirec <olivier.cloirec@free.fr>
Message-ID: <1247245275.3424381249135655265.JavaMail.root@zimbra1-e1.priv.proxad.net>
In-Reply-To: <127942918.3423621249135127579.JavaMail.root@zimbra1-e1.priv.proxad.net>
Subject: Re: nosy with PCILynx (not v2)
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: linux1394-devel@lists.sourceforge.net

Hi Jonathan,=20

Thanks for your answer and sorry for the lack of informations, it has been =
a long since I post to a list!

Actually, I want to scan the device protocol (async) and develop a driver b=
ased on FFADO.
I'm working with last SVN tree version of FFADO.

1) the device is an Hercules 16/12 FW with vendorid =3D 0x000008D3, modelid=
 =3D 0x00010001
http://www.tomshardware.com/reviews/hercules-16,975.html
It works on Windows XP and Vista with the driver version 5.3.4.9 WHQL.

2) I'm running a 2.6.26-gentoo-r2 kernel. I haven't tried with another vers=
ion right now.

3) I'm running the last nosy git tree version as found on http://cgit.freed=
esktop.org/~krh/nosy/tree/

4) the topography is the same as you suggested i.e.
Audio device ------- PCILynx ------- Other PC

I also tried basic test on ffado with a PCI OHCI card on the same PC where =
PCILynx is installed:
Audio device ------- PCILynx ------- OHCI
When I run ffado-svn/libffado/tests/ffado-test Discover (for looking at a d=
evice) I get no info (see attached discover.txt).

When I'm running the same test with the following direct plugging:
Audio device ------- OHCI
It successes and give me informations belonging to my audio device (see dis=
cover2.txt)

Also, when I use this topography:
Audio device ------- OHCI ------- Other PC
I'm able to use the sound device with "Other PC" as if it were "Audio devic=
e ------- Other PC" and I'm also able to capture ISO streaming packets with=
 dumpiso (I have a good knowledge of the streaming protocol used by the dev=
ice now).

I got the following sheets dealing with PCILynx/PCILynx-2 chipset:
http://www.eetindia.co.in/ARTICLES/2001APR/2001APR25_NTEK_CT_AN2.PDF?SOURCE=
S=3DDOWNLOAD
http://www.eetindia.co.in/ARTICLES/2001APR/2001APR25_NTEK_CT_AN.PDF?SOURCES=
=3DDOWNLOAD
In the second one, there is a Changelog (p. 135). To my mind, snooping mode=
 is OK with TSB12LV21A.
The only significant difference is the FIFO size.

Thanks again for your help, tell me if you need more infos.
I prefer Cc the list unless you got a better place (list/forum?) to talk ab=
out (may be it would be useful for someone else.

Regards,
Olivier


----- "Jonathan Woithe" <jwoithe@localhost> a =C3=A9crit :=20
> Hi Olivier=20
>=20
> > I have just bought an old PCILynx device for using with nosy. It's a=20
> > Solectron brand one with a chipset TSB12LV21APGF (so a TSB12LV21A I=20
> > think?), not a TSB12LV21B. I got some issue with scanning. When I put=20
> > this card between a host computer (Windows OS) and my firewire camcorde=
r,=20
> > I can grab a lot of traffic (Read/Write request/response).=20
>=20
> Ok, that seems to be behaving as expected. Furthermore, as far as nosy is=
=20
> concerned I'm not sure there's a whole lot of difference between the PCIL=
ynx=20
> and the PCILynx v2. However, I haven't compared the datasheets in a whole=
=20
> lot of detail though and I could be missing something.=20
>=20
> That said, the fact that you're seeing packets tends to suggest that thin=
gs=20
> are working.=20
>=20
> > When I replace my cam with a firewire sound device, there are Read=20
> > resquests but no response. The traffic seems to be blocked and the Wind=
ows=20
> > driver doesn't detect the device. I was wondering if this is due to the=
=20
> > chipset? Has anyone got success with one of these?=20
>=20
> To make any specific comments I'm going to need a bit more information.=20
>=20
> 1) Which firewire audio device are you using?=20
>=20
> 2) What kernel version are you running?=20
>=20
> 3) Which nosy version are you using?=20
>=20
> 4) How exactly have you got the firewire bus wired?=20
>=20
> In regard to 4, the most reliable topography to use is as follows:=20
>=20
> Audio device ------- PCILynx ------- Other PC=20
>=20
> That is, you use two ports on the PCILynx card - one does to your audio=20
> device while the other goes to the other PC (from your email I *think* th=
is=20
> is what you've done, but it pays to make sure). I have personally used th=
is=20
> setup with a few different firewire audio devices with great success in=20
> connection with my work on FFADO (www.ffado.org). Admittedly this was wit=
h=20
> a "v2" PCILynx but I doubt there's anything about the original version wh=
ich=20
> would stop this working.=20
>=20
> The fact that your PCILynx setup works with your camcorder suggests to me=
=20
> that the basic setup is ok. I can't see any immediate reason why things=20
> would stop working when you have an audio device plugged in instead. Mayb=
e=20
> the device is expecting bus power and isn't getting it, or something else=
=20
> even more obscure. Hopefully with the additional information requested we=
=20
> can work through the possibilities and get things working for you.=20
>=20
> Since this topic is a little off-topic for the ieee1394 list you might li=
ke=20
> to follow up with me privately on this.=20
>=20
> Regards=20
> jonathan=20
>=20
> PS: depending on what audio device you have, the FFADO project may alread=
y=20
> support it. Have you had a look at www.ffado.org?=20
>



