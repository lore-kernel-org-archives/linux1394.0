Message-ID: <4A12A3F1.1090307@s5r6.in-berlin.de>
Date: Tue, 19 May 2009 14:20:01 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Get number of iso context
References: <4A0BAFDF.5070802@alunos.isel.ipl.pt>
	<4A0ED065.80606@joow.be>	<4A11CF18.9080808@alunos.isel.ipl.pt>
	<4A11DDE7.7090708@joow.be> <4A128F62.3010704@alunos.isel.ipl.pt>
In-Reply-To: <4A128F62.3010704@alunos.isel.ipl.pt>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
Cc: linux1394-devel@lists.sourceforge.net, Pieter Palmers <pieterp@joow.be>

Alaney D=F3ria wrote:
> Pieter Palmers wrote:
>> If you want it to work ASAP IMHO your best chances are FFADO. But I=20
>> might be a bit biased.
>>
> Ok, let do this then. if you have any documentation that might help, or=20
> point me to some direction, I will take the code from svn. Another thing=
=20
> I forget to say, the actual windows driver for this device,  support the=
=20
> device as another sound card, this would allow to use the mixer table=20
> (yamaha n8/n12)  not only for professional use but also to games, and=20
> movies.

That would be the mid-term goal of the GSoC project --- exposing as many=20
FireWire audio devices as we can reasonably support as an ALSA device,=20
so that a lot of generic Linux/ Unix software can use them like other=20
sound devices.  Modulo the dirty details of device configuration...

BTW, some desktop oriented audio middleware like for example xine-lib=20
can be configured to work with Jack too, so that generic desktop audio=20
software which can use these backends (Amarok and the likes) should be=20
able to access FreeBoB- and FFADO-driven devices already today --- or=20
that's what I understood.  Someone correct me if I'm wrong.  (I have yet=20
to test FireWire audio myself; in the end I'm just a FireWire storage user.)
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D-=3D -=3D=3D-=3D
http://arcgraph.de/sr/



