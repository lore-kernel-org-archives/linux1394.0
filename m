Message-ID: <439C13FA.8040401@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: How can I get the number of ISO channels of a card?
References: <1134279591.2425.11.camel@localhost>	 <439C097A.6030403@s5r6.in-berlin.de> <1134300814.2425.29.camel@localhost>
In-Reply-To: <1134300814.2425.29.camel@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 11 03:58:01 2005
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <damien@douxchamps.net>
Cc: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Damien Douxchamps wrote:
> On Sun, 2005-12-11 at 12:11 +0100, Stefan Richter wrote:
>>ohci1394_pci_probe() contains two debug messages which print these=20
>>numbers which are obtained from hardware registers.
...
> Thus the info exists, this is very good news. But my question was not
> very clear: I'm actually looking for a way to get this
> "ohci->nb_iso_rcv_ctx" inside libdc1394 in order to avoid to assign
> invalid ISO contexts.
>=20
> Is there a way to get this number out of the kernel space into the
> library? (I've never worked with ohci1394)

There are a few possibilities:

   - As a shortcut, ohci1394 could make these numbers (and even those
     of currently used vs. free contexts) available via sysfs attributes.
     But that would basically create a new interface between userspace
     (libdc1394) and ohci1394, which is not a clean solution.

   - As a variation of this, we could extend the low/mid level interface
     of the 1394 drivers and let ieee1394 export those sysfs attributes.
     Also not extremely clean.

   - Alternatively, we could extend
       =B7 the low/mid level interface of the 1394 drivers,
       =B7 raw1394,
       =B7 libraw1394 (and/or if desired, libdc1394)
     to pass such information up through the layers.

Before doing this, the use case and information requirement should be=20
made more clear. Do you just want to avoid that initialization of iso=20
reception/transmission eventually fails because application software=20
does not know what the limits are, and error values are too unspecific?

You are more interested in the number of _unused_ contexts than in the=20
total number of hardware-implemented contexts, right?
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D-=3D =3D=3D-- -=3D-=3D=3D
http://arcgraph.de/sr/



