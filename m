Subject: Re: libdc1394 compatible cameras wanted
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <401CFCBB.3050706@informatik.uni-bremen.de>
References: <9724.1075446345@www66.gmx.net>
	 <401CFCBB.3050706@informatik.uni-bremen.de>
Message-Id: <1075723155.370.27.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 04:00:02 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>
Cc: Alexander Neundorf <a.neundorf-work@gmx.net>

Hi Alexander, Arne,

On Sun, 2004-02-01 at 14:18, Arne Caspari wrote:
> Alexander,
>=20
> Damien=B4s list is really a great source of information regarding dcam=20
> 1394 cameras.
>=20
> However, you say you are looking for photo cameras. Do you mean still=20
> image cameras by that?
>=20
> AFAIK libdc1394 does not support the still image portion of dcam1394.=20
> Whether this cameras also support the other modes of dcam is beyond my=20
> knowledge - I never saw a device supporting the still image portion of=20
> the dcam standard. Most still image cameras will present themselfes as=20
> mass storage devices.
>=20
>   -Arne

Ooops! I completely missed the word 'photo'! ;-)

Regarding still image format (aka Format_6), AFAIK there is no camera
supporting this format. Some cameras for microscopy are of great quality
while still supporting video and also IIDC. However, once again, no
digital back (etc...) is known to support IIDC.

As a rule of thumb you can say that a camera will not be compliant with
IIDC if it has more than 3e6 pixels.

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html





