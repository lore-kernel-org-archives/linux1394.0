Subject: Re: Failure to detect a device upon plugin
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <1078836542.387.44.camel@spiff>
References: <1078836542.387.44.camel@spiff>
Message-Id: <1078837331.387.50.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  9 05:19:03 2004
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux 1394 development list <linux1394-devel@lists.sourceforge.net>

Just a little more info:

On another computer (running 2.4.23) it works well and the SelfID
packets are correct (0x8...). The machine that does not work is running
2.4.25, but it also fails with 2.4.22.

Damien

On Tue, 2004-03-09 at 13:49, Damien Douxchamps wrote:
> Dear all,
>=20
> [sorry, my mouse pointer was strangely attracted by the 'send' button]=20
>=20
> One of the cameras I use (Basler) is not detected upon plugin.
>=20
> Some facts:
> - the camera itself is fine (it works on other computers)
> - other cameras are properly detected
> - the camera was detected correctly 'some time ago'. Unfortunately I've
> not been able to know when and with which software version.
>=20
> The problem can be solved by doing the following change in ohci.c:
>=20
> ohci1394.c L2424 - L2430:
>=20
>                         if (!(node_id & 0x80000000)) {
>                                 PRINT(KERN_ERR, ohci->id,
>                                       "SelfID received, but NodeID invali=
d "
>                                       "(probably new bus reset occurred):=
 %08X",
>                                       node_id);
> +                               //goto selfid_not_valid;
> -                               goto selfid_not_valid;
>                         }
>=20
> In the logfile I can see the following message:
>=20
> ohci1394_0: SelfID received, but NodeID invalid (probably new bus reset o=
ccurred): 0800FFC0
>=20
> where one can see that the first '8' has been shifted 4 bits ( >>4 ).
> Cameras that work correctly yield the following line:
>=20
> ohci1394_0: SelfID packet 0x807f8c56 received
>=20
> so that the Basler camera might be the trouble...
>=20
> Is the 'goto selfid_not_valid' really mandartory or can it be safely
> removed?
>=20
>=20
> Damien
--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html





