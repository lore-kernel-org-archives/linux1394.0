Message-ID: <4C13BDED.7090507@s5r6.in-berlin.de>
Date: Sat, 12 Jun 2010 19:03:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: send_phy_packet
References: <D2C66C68-3E2B-4E6A-8CE5-0DFE489EB0CB@etit.tu-chemnitz.de>
	<4C1029C0.5070105@s5r6.in-berlin.de>
	<DFCE798B-3196-4474-AAAC-D38A51FCE729@etit.tu-chemnitz.de>
In-Reply-To: <DFCE798B-3196-4474-AAAC-D38A51FCE729@etit.tu-chemnitz.de>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Sebastian_Sch=FCppel?= <sebastian.schueppel@etit.tu-chemnitz.de>
Cc: linux1394-devel@lists.sourceforge.net

Sebastian Sch=FCppel wrote:
> Stefan Richter wrote:
>> Can you describe for what purposes you are going to transmit PHY
>> packets?  Surely not for a unit architecture initiator driver or target
>> driver, also evidently not for VersaPHY transactions.  Is this for
>> hardware bring-up, or experiments with bus management, or...?
>=20
> We do some bus management experiments. Also further on in our project we
> want to guaranty that a certain device in the network becomes bus root.
> Thus we need to send phy config packets.

OK.  So you will run it in a ore or less controlled environment --- both
regarding the hardware and also regarding device file access privileges,
I suppose.

[...]
>> because VersaPHY packets use the second quadlet for extra data, not for
>> the inverse of the first quadlet.
>=20
> Didn't know about VersaPHY packets.=20

I didn't know this either, until recently.

>> c) I wonder how this fits into the one-device-file-per-node model of the
>> character device file interface of firewire-core and the device security
>> policies that rely on this model.  We cannot add this without further
>> consideration and some security measures.
>=20
> Well I don't think I have enough experience in this arena to be able to
> comment on security issues ...=20

I will ask for opinions in another thread, together with the issue of
broadcast write request support to core CSRs that Clemens recently
brought up.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D=3D-=3D- -=3D=3D- -=3D=3D--
http://arcgraph.de/sr/



