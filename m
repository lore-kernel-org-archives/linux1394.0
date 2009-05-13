Message-ID: <4A0AFADE.5000609@s5r6.in-berlin.de>
Date: Wed, 13 May 2009 18:52:46 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Get number of iso context
References: <4A0AB70B.7010300@alunos.isel.ipl.pt>
In-Reply-To: <4A0AB70B.7010300@alunos.isel.ipl.pt>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?Alaney_D=F3ria?= <27978@alunos.isel.ipl.pt>
Cc: linux1394-devel@lists.sourceforge.net

Alaney D=F3ria wrote:
> Hi I'm trying to port the alsa-amtp (mlan -=20
> http://mlanalsa.sourceforge.net/ )  driver to kernel 2.6.

Interesting.  I didn't know that this driver exists.

> The driver model will be the same, to add firewire support  on alsa.

Well, Mircea already replied --- would be good if you two could work=20
together.

> I need to know the best/easiest way to get number of available channels=20
> and bandwidth.

Do you really mean channels and bandwidth of the bus, or rather DMA=20
contexts like the subject suggests?

Either way, what you actually need is a way to atomically allocated one=20
or the other.  This is because other users of the bus or controller may=20
allocate (and deallocate) them at any time.

To atomically allocate a DMA context, simply use the isochronous context=20
creation function of the 1394 kernel subsystems.

To atomically allocate a channel or/and bandwidth, follow the procedure=20
outlined in IEEE 1394.  (In version 2008 of the spec:  clauses 8.4.2.9=20
and 8.4.3.)  However, the firewire-core driver has a super-simple API=20
for this procedure, so you don't actually need to be concerned with the=20
details.  The function is called fw_iso_resource_manage():
http://git.kernel.org/?p=3Dlinux/kernel/git/torvalds/linux-2.6.git;a=3Dblob=
;f=3Ddrivers/firewire/fw-iso.c;h=3D2baf1007253e66a972b357d37b62b1e245d26bcd=
;hb=3DHEAD#l266

To be exact, one detail of the channel/ bandwidth management protocol=20
still needs to be observed by the caller:  the 1000ms grace period after=20
last bus reset, per 1394 clause 8.4.2.9.  firewire-core currently=20
provides (enforces) this only to userspace drivers but not to=20
kernelspace drivers.  Perhaps we should add a variant of this feature to=20
the in-kernel API too.

[...]
> Another thing I would suggest is to add the following code to librom to=20
> detect mlan devices, just in case anyone need to use the library.

Easiest would be if you post a patch (unified diff) and Cc: Dan Dennedy=20
on the posting or send directly to Dan.

> --------------------rom1394.h---------------------------
> ....
> +
> typedef enum rom1394_node_types_enum {
>     ROM1394_NODE_TYPE_UNKNOWN,
>     ROM1394_NODE_TYPE_DC,
>     ROM1394_NODE_TYPE_AVC,
>     ROM1394_NODE_TYPE_SBP2,
>     ROM1394_NODE_TYPE_CPU,
>     ROM1394_NODE_TYPE_AMTP  //MLAN PROTOCOL
> } rom1394_node_types;
> +
> ....
>=20
> -----------------rom1394_main.c-------------------------
> //Description: this change is to allow the Mlan Enabler to
> identify the device as mlan, and to use the proper driver.
> ...
> +
> rom1394_node_types rom1394_get_node_type(rom1394_directory *dir)
> {
>=20=20=20
>     if (dir->unit_spec_id =3D=3D 0xA02D)
>     {
>         if (dir->unit_sw_version =3D=3D 0x100)
>         {
>             return ROM1394_NODE_TYPE_DC;
>               }
>               else if(dir->unit_sw_version =3D=3D 0x300) //ID protocol fo=
r=20
> AMTP or 61883-6 (MLAN)
>               {
>                  return ROM1394_NODE_TYPE_AMTP;
>               }
>         else if (dir->unit_sw_version & 0x010000)
>         {
>             return ROM1394_NODE_TYPE_AVC;
>         }
>     }
>     else if (dir->unit_spec_id =3D=3D 0x609E && dir->unit_sw_version =3D=
=3D 0x10483)
>     {
>         return ROM1394_NODE_TYPE_SBP2;
>     }
>     return ROM1394_NODE_TYPE_UNKNOWN;
> }
> +

Is this correct?  So far I thought 61883-6 units had Unit_SW_Version=20
0x010001 like any other AV/C units, and then whatever subunit types.
--=20
Stefan Richter
-=3D=3D=3D=3D=3D-=3D-=3D=3D=3D -=3D-=3D -=3D=3D-=3D
http://arcgraph.de/sr/



