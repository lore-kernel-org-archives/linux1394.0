Subject: Re: Fun with libdc1394-0.9.1
From: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
In-Reply-To: <3FB45BCF.1020902@irl.cri.nz>
References: <3FB45BCF.1020902@irl.cri.nz>
Message-Id: <1069059854.400.46.camel@spiff>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 17 01:06:05 2003
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Johann Schoonees <j.schoonees@irl.cri.nz>
Cc: linux1394-devel@lists.sourceforge.net, dan@dennedy.org

Hi Johann,

On Fri, 2003-11-14 at 05:36, Johann Schoonees wrote:
>=20
> Thanks to the people who wrote libdc1394!  Here is some of my experience =
using it in case it's useful to someone.

Thanks. Comments and improvements are always appreciated! :-)

> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> It would be nice to be able to compile libdc1394 without #including <stdi=
o.h>.  Then it could be used in embedded processors that don't have convent=
ional I/O.
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> The drop_frames and dma_device_file members of the dc1394_cameracapture s=
tucture are not initialized in dc1394_setup_format7_capture() and are not i=
n its argument list.  They are used in _dc1394_dma_basic_setup() and dc1394=
_dma_multi_capture().

Damn. This really shouldn't happen. Nice catch! The 2 missing parameters
(dma device filename and bum_buffers) have been added to the format7 dma
setup function.

> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> Giving USE_RECOMMENDED (which is #defined in dc1394_control.h as -3) to t=
he bytes_per_packet argument of dc1394_dma_setup_format7_capture() does not=
 work because the code that is meant to set the bytes per packet is never r=
eached in _dc1394_basic_format7_setup():
>=20
> if (bytes_per_packet =3D=3D USE_RECOMMENDED)
> {
>  if (bytes_per_packet>0)
>      dc1394_set_format7_byte_per_packet(handle, node, mode,
>                                         recom_bpp);
>  else
>      ...
>=20
> I think the second if statement should read "if (recom_bpp>0)".

This was corrected some time ago in the CVS. The management of
bytes_per_packet is now performed by a switch() statement.

> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> The name of the min_bytes argument to dc1394_query_format7_packet_para() =
is misleading.  It is not the minimum number of bytes per packet, it is the=
 unit number of bytes (see the 1394 DCAM specification version 1.20).  It s=
hould rather be called unit_byte_per_packet.  It implies that the bytes_per=
_packet must always be equal to unit_byte_per_packet * n where n is an inte=
ger.  The code in _dc1394_basic_format7_setup() where it says
>=20
> if (bytes_per_packet < min_bytes)
>  bytes_per_packet =3D min_bytes;
>=20
> is not exactly wrong but it is not quite right either.  It should read:
>=20
> bytes_per_packet =3D min_bytes*((bytes_per_packet + min_bytes - 1)/min_by=
tes);
> if (bytes_per_packet < min_bytes)
>  bytes_per_packet =3D min_bytes;
>=20
> or even better with unit_byte_per_packet substituted for min_bytes.  I am=
 not sure about the comment in the code
>=20
> /*
> * TODO: bytes_per_packet must be full quadlet
> */
>=20
> Perhaps it refers to the problem above, but I don't see anything about it=
 having to be a quadlet in the specification.

This was also updated (same section as above). Please have a look at the
CVS and tell me if you see anything wrong.

> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> dc1394_query_format7_color_id() and dc1394_query_format7_color() both see=
m to return one of the sequentially enumerated Format 7 colour coding IDs C=
OLOR_FORMAT7_... defined in dc1394_control.h.  But the definition of the CO=
LOR_CODING_INQ register in the 1394TA DCAM spec 1.20 says that it is a bitf=
ield giving all the colour codings the camera is capable of, not a coding I=
D.  I am sure how to interpret the value returned by dc1394_query_format7_c=
olor().  On my Basler 602f camera (which transmits mono 8-bit frames) I get=
 0x80000000.

dc1394_query_format7_color_coding_id returns the coding ID + COLOR_FORMAT7_=
MIN,
which fits the coding IDs defined in the .h. That is because offset 0x010h =
is not
bit-wise but contains one 8bit number.

The second function (dc1394_query_format7_color_coding) returns the
content of the the offset 0x014h and is used to get the camera
capabilities. There was a harmless but misleading bug in the function
(line 802 is crap), which is now corrected.

0x80000000 is 1000...00 in binary. The only format supported by your
camera is the one corresponding to the first bit of the quadlet, which
is MONO_8. If you read 0x010h, you should get 320 (COLOR_FORMAT7_MONO8).

> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> Although functions dc1394_set_one_shot() and dc1394_unset_one_shot() exis=
t, there is no dc1394_get_one_shot().  Same for dc1394_set/unset_multi_shot=
().  Without such functions libdc1394 gives an embedded system no way of te=
lling whether an external trigger has tripped a one-shot transmission.
>=20
> My attempt:
>=20
> int dc1394_get_one_shot(raw1394handle_t handle, nodeid_t node, dc1394bool=
_t *is_on)
> {
>   quadlet_t value;
>   int retval =3D GetCameraControlRegister(handle, node,
> 					  REG_CAMERA_ONE_SHOT, &value);
>   *is_on =3D ((value & ON_VALUE) !=3D 0);
>   return (retval ? DC1394_FAILURE : DC1394_SUCCESS);=09
> }
>=20
> and similarly for dc1394_get_multi_shot() (could one return the number of=
 frames left?).

Nice addition.

> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> dc1394_dma_release_camera() is dangerous to call (eg. in a general exit/c=
leanup routine) if it was not preceded by a call to _dc1394_dma_basic_setup=
().  As it stands, _dc1394_num_using_fd[port] could become negative with ba=
d consequences in a subsequent call to _dc1394_dma_basic_setup().  It also =
risks hanging indefinitely if the fd won't close for some reason.
>=20
> Suggested patch:  diff -Naur dc1394_capture.c dc1394_capture_new.c
> --- dc1394_capture.c    2002-10-23 02:14:39.000000000 +1300
> +++ dc1394_capture_new.c        2003-09-24 11:41:41.000000000 +1200
> @@ -569,6 +569,20 @@
> if (camera->dma_ring_buffer)
> {
> munmap((void*)camera->dma_ring_buffer,camera->dma_buffer_size);
> +
> +       _dc1394_num_using_fd[camera->port]--;
> +
> +       if (_dc1394_num_using_fd[camera->port] =3D=3D 0)
> +       {
> +           /*
> +           while (close(camera->dma_fd) !=3D 0)
> +           {
> +               printf("(%s) waiting for dma_fd to close\n", __FILE__);
> +               sleep(1);
> +           }
> +           */
> +           close(camera->dma_fd);
> +       }
> }
>=20
> if (camera->dma_extra_buffer !=3D NULL)
> @@ -576,19 +590,6 @@
> free( camera->dma_extra_buffer);
> }
>=20
> -    _dc1394_num_using_fd[camera->port]--;
> -
> -    if (_dc1394_num_using_fd[camera->port] =3D=3D 0)
> -    {
> -
> -        while (close(camera->dma_fd) !=3D 0)
> -        {
> -            printf("(%s) waiting for dma_fd to close\n", __FILE__);
> -            sleep(1);
> -        }
> -
> -    }
> -
> return DC1394_SUCCESS;
> }

Seems like a good idea to me. Dan, I committed this to the CVS but feel
free to adjust that part: you're the DMA guy ;-)

> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> There seems to be no way of polling video1394 via libdc1394 to see if a f=
rame has been received.  Calls to dc1394_dma_multi_capture() risk blocking =
indefinitely on the VIDEO1394_LISTEN_WAIT_BUFFER ioctl call if ISO_EN is of=
f or an external trigger signal does not arrive.  It would be nice to be ab=
le to ask dc1394_dma_multi_capture() to send a VIDEO1394_LISTEN_POLL_BUFFER=
 command instead on the ioctl call.
>
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> In dc1394_dma_multi_capture(), the filltime is not available for any fram=
es copied into dma_extra_buffer (when drop_frames=3D=3D0).
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> In dc1394_dma_multi_capture(), the filltime does not always refer to the =
frame returned in capture_buffer when drop_frames!=3D0.
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> In dc1394_dma_multi_capture(), it is not possible to find out by how many=
 frames we are behind in the dma ring buffer without copying the extra fram=
es into dma_extra_buffer (with drop_frames=3D=3D0) and losing their filltim=
es.
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> In dc1394_dma_multi_capture(), it is not possible to find out how many fr=
ames were dropped from the dma ring buffer when drop_frames!=3D0.
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D
>=20
> A segfault is caused in dc1394_dma_multi_capture() if drop_frames is chan=
ged from 1 to 0 after setup, because dma_extra_buffer is a null pointer in =
memcpy().
>=20
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D

Dan, could you please have a look at these issues when you have some
time?

> Changing the frame rate or image size after Format 7 set-up can cause wha=
t looks like DMA buffer overruns.  I have tried messing with the values ass=
igned to quadlets_per_frame in _dc1394_basic_format7_setup() in order to en=
sure that more than enough DMA buffer space gets allocated.  It seems to me=
 that video1394 expects exactly the right amount of memory allocated per fr=
ame and no more.  If that is so, then dc1394_set_format7_image_size() is pu=
rely cosmetic, and dc1394_set_format7_byte_per_packet() (to change frame ra=
te) is Russian roulette.  It would be nice to be able to change frame rates=
 and image sizes (and color codings) in Format 7 without having to close an=
d re-open the video1394 driver.

On the fly changes are not supposed to happen right now. I understand it
would be a plus. I don't have time for this at the moment but I welcome
any patch/suggestion.

When we have resolved the critical issues presented here we will make a
new release: lot's of things have happened in a year...

Thanks for your comments and ideas,

Damien

--=20
  _    Damien Douxchamps
 (=B0-   PhD Student / Research Assistant
 //\   Image Processing Group, Telecom Laboratory, UCL, Belgium
 V_/_  http://www.tele.ucl.ac.be/MEMBERS/Douxchamps_Damien_e.html




