Subject: Re: video1394 driver problems with DCAM camera (Basler)
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <20021223150023.GS504@hopper.phunnypharm.org>
References: <006e01c2aa72$17344390$1f00a8c0@FujitsuLaptop>
	 <1040648119.1164.6.camel@hobbes.tele.ucl.ac.be>
	 <20021223150023.GS504@hopper.phunnypharm.org>
Message-Id: <1040663100.1163.60.camel@hobbes.tele.ucl.ac.be>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 07:31:07 2002
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Rishi Viner <rishiviner@pavement.com.au>, linux1394-devel@lists.sourceforge.net, David Ergo <ergo@tele.ucl.ac.be>

Hi Ben, all,

We have several computers here, and all computers with more than 1GB or
more have more than erratic results: no image, system lockup,...

If I add the parameter 'mem=3D896M' at the kernel boot, everything is
fine. If I recompile the kernel without hi memory support, everything is
fine again.

There was a thread about this initiated by David Ergo some time ago on
libdc1394-devel, and the conclusion, IIRC, was that video1394 was using
old-style DMA while a new PCI API is now available. I don't know much
about these kernel innards stuff so I can't help much more...

Damien

On Mon, 2002-12-23 at 16:00, Ben Collins wrote:
> On Mon, Dec 23, 2002 at 01:55:20PM +0100, Damien Douxchamps wrote:
> > Hi Rishi,
> >=20
> > Do you have more than 1GB memory on your machine? video1394 does not
> > work with 1GB+ memory.
>=20
> How did you come to this conclusion?
--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




