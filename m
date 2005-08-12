Message-ID: <B24387D33D980A478A2BE113479D3D4644D226@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: RE: Some Questions about Libraw1394 Please Help
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 12 06:46:09 2005
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: 'Michal Porzuczek' <mporzuczek@gmail.com>

Hi Michal,

>> > He has a camera that captures >1000 FPS high resolution images (
512x512
>> > or even 1024x1024 ) to internal memory. The images have to be fetched
>> > asynchronously.
>The commands sent to/from the camera are sent asynchronously but the
>images that are fetched from the camera isosynchronously.

No I am a bit more confused. With isochronous transfer of your image data=20
you can get only 31.25 MByte/sec in either iidc or propriatary mode. That=20
results from the 125 =B5s bus cycle. I assume you have a pretty big interna=
l=20
memory on board of your camera and you transfer the fast aqcuired images=20
"slowly" via isochronous transfer is that right? So there must be a command
to start acquisition and a command to start the transmission am I right?

> The images are of less importance right now, all I want to do right
> now is actually communicate with the camera, try to actually send a
> command to the camera and get a response from it. I attached the
> command list pdf, and a telegram header file for the Windows SDK,
> hopefully this will clear some things up. What I'm trying to do so far
> is just to get the camera information. The weird thing is:

> for the following code:
> quadlet_t test =3D 0x100110;
> raw1394_write(handle, raw1394_get_local_id(handle), 0xF8000000L, 4,
&test);

Why are you using "raw1394_get_local_id(handle)"? Do you want to send this=
=20
quadlet to the local host? Maybe that is your only problem. I would
recommend=20
to enumerate the bus via raw1394_get_port_info to retrieve your local host=
=20
controller information and the information how many devices are attached to=
=20
each port.  A node address on IEEE1394 may look like that:=20
	nodeid_t addr =3D ( 1023 << 6 ) | nodenr;


best regards
Matthias
=20
_________________________________

  Dipl.-Inf. Matthias H=E4nel
  Internet: www.baumeroptronic.de



