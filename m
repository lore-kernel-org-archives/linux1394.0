Message-ID: <4043C581.8050703@bitplanet.net>
From: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>
MIME-Version: 1.0
Subject: Re: Takers on converting dv/amdtp/video1394 to rawiso code?
References: <20040301041558.GJ1078@phunnypharm.org> <40438FC3.60009@bitplanet.net> <20040301201152.GD1078@phunnypharm.org> <40439D45.1040900@bitplanet.net> <20040301202646.GG1078@phunnypharm.org> <4043A2A5.8030500@bitplanet.net> <4043AE9B.2080109@controlnet.com>
In-Reply-To: <4043AE9B.2080109@controlnet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  1 15:34:02 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Mark Knecht <mknecht@controlnet.com>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net

Mark Knecht wrote:
> Kristian H=F8gsberg wrote:
>=20
>> Also, there is hardly any IEEE1394 audio hardware available, unlike
>>  the market you have around DV-equipment.
>>=20
>> Krisitian
>>=20
>=20
> Chcken and egg, There is LOTS of pro/semi-pro 1394 audio equipment
> out there, and I own some of it, but I won't purchase any of it for
> use under Linux as there's no one willing to write drivers. The main
> two reasons people site are:
>=20
> 1) Lack of hardware specifications for specific devices. This is far
> and away the biggest hurdle I think.
 >
> 2) Uncertainty about talking to this equipment over the Linux 1394
> stack.

Well I have a third reason for not writing a driver to work with these=20
devices: I dont have any of this equipment to play with... I'm pretty=20
sure the control protocol could be reverse engineered with a sniffer and=20
the streaming is most likely IEC61883-6 based, so it could be done.

> I'll leave it to you guys as to the order you do new work vs. remove
> older stuff from the tree, but I know there are people that wish
> they could use this equipment with Linux.

To get back to this point: the current driver doesn't work with any of=20
these devices in its current state, so we wouldn't be taking anything=20
aways from these people.

 > A few links to show you
> what's going on in the Windows/Mac world:
>=20
> What I own:
>=20
> http://www.digidesign.com/products/digi002rack/
>=20
> ...and other groovy stuff:
>=20
> MidiMam:=20
> http://www.midiman.com/index.php?do=3Dproducts.main&ID=3D5f35def5b4107998=
b11119907053a313
>=20
>=20
> http://www.midiman.com/index.php?do=3Dproducts.main&ID=3D77b8b59a677defc6=
7c40d33428b4014a
>=20
>=20
>=20
> Mark of the Unicorn:=20
> http://www.motu.com/english/motuaudio/896/body.html=20
> http://www.motu.com/english/motuaudio/828/body.html
>=20
> Presonus: http://www.presonus.com/html/products/firestation.html
>=20
> ...just to quickly name a few! ;-)
>=20
> I believe the Presonus offering is straight MLan or whatever is the=20
> non-Yamaha part of that. (aamtd - is that what it's called here?)

The driver is called AMDTP - audio and music data transmission protocol,=20
the "music data" part referring to MIDI over ieee1394.  This standard=20
started as an 1394ta.org specification, and is often also referred to as=20
A+M.  Now it has been added to the IEC61883 standard family as=20
IEC61883-6.  It specifies the streaming format only, i.e. it specifies=20
how the audio samples are timestamped packetized.  The control protocol=20
is a different standard, and can be AV/C which typically is used in=20
consumer hi-fi products such as

http://www.stereophile.com/digitalsourcereviews/1203sony/

http://www.pioneerelectronics.com/pna/product/detail/0,,2076_4155_41448491,=
00.html

or for the product you mention most likely mLan, which is a control=20
protocol developed by Yamaha.  They say that it's an open standard... in=20
the sense that they offer "generous licensing agreements" (see=20
http://www.global.yamaha.com/news/2000/20001219.html).

> I'm not suggesting you change anything you're doing. I just want you
> to know that there is equipment those of us doing pro & semi-pro
> audio would love to use if we could. None of us can afford to buy
> these things and then just sit on them for a year waiting for someone
> to get interested, but we are interested!

I wouldn't mind doing some work to get this stuff integrated with JACK=20
or GStreamer, but I dont have the gear :(

Kristian



