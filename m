Subject: Re: libdc1394 compatible cameras wanted
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <8103.1075724418@www1.gmx.net>
References: <1075723155.370.27.camel@spiff>  <8103.1075724418@www1.gmx.net>
Message-Id: <1075724875.370.33.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 04:29:00 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alexander Neundorf <a.neundorf-work@gmx.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

On Mon, 2004-02-02 at 13:20, Alexander Neundorf wrote:
> Does this basically mean that there are no digital cameras with more than=
 3
> megapixel which work under=20
> linux ?=20

Yes, most will work, but as Arne pointed out they will be seen as file
system. You can access these cams by using sbp2. I have no idea how you
can change the cameras parameters in this case, because sbp2 is
obviously limited to file access.

> Are there technical reasons why they don't support IIDC ?=20

IIDC is for video cameras, not for photo cameras.=20

What are the specs of the camera you need? (pixel count, sensor, mech.
interface,...)

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html





