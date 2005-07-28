In-Reply-To: <67BDC44EE870F04183CA36084D53EA9B11869882@fl51m01a.space.honeywell.com>
References: <67BDC44EE870F04183CA36084D53EA9B11869882@fl51m01a.space.honeywell.com>
Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <d0a6c9c2b177e5edfc7eee328d1a8c50@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: Help with raw1394 isoch receive
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jul 28 11:02:14 2005
Content-Type: text/plain; charset="WINDOWS-1252"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Satinoff, Brianna (FL51)" <Brianna.Satinoff@honeywell.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

=0D
On Jul 28, 2005, at 8:42, Satinoff, Brianna (FL51) wrote:=0D
=0D
> Hello,=0D
> =A0=0D
> I=92m having trouble getting the Linux raw1394 driver with the =0D
> libraw1394 API to perform isochronous receives. My Red Hat machine is =0D
> connected through 1394 to a Mindready CompactPCI 1394 card, which is =0D
> being controlled by a Motorola MCP750 single board computer. The =0D
> gscanbus utility sees this card, but says its type is =93unknown=94 and =
=0D
> that the configuration header is the wrong length. But I can do async =0D
> reads and writes with this card with the 1394commander utility without =0D
> a problem.=0D
=0D
I'm confused about your setup. Your running RHLinux on an MCP750 single =0D
board computer and that's where the Mindready card is at. What's your =0D
other device? Another Linux box? It has TWO cards in it? Or? "Port" in =0D
the libraw context basically means "card". Which kernel/libraw are you =0D
working with?=0D
=0D
> Here=92s my isoch code:=0D
> =A0=0D
> #include <errno.h>=0D
> #include <string.h>=0D
> #include <stdlib.h>=0D
> #include <stdio.h>=0D
> #include <libraw1394/raw1394.h>=0D
> =A0=0D
> int isoHandler(raw1394handle_t handle,=0D
> =A0=A0=A0=A0=A0 unsigned char *data,=0D
> =A0=A0=A0=A0=A0 unsigned int *len,=0D
> =A0=A0=A0=A0=A0 unsigned char *tag,=0D
> =A0=A0=A0=A0=A0 unsigned char *sy,=0D
> =A0=A0=A0=A0=A0 int cycle, /* -1 if unknown */=0D
> =A0=A0=A0=A0=A0 unsigned int dropped)=0D
> {=0D
> =A0=A0=A0 printf("Iso packet received! Length %d, first quad %.8x\n", *le=
n, =0D
> *data);=0D
> =A0=A0=A0 return RAW1394_ISO_OK;=0D
> }=0D
=0D
This part confuses me. That it even compiles confuses me. That's what =0D
an xmit handler looks like. Not a recv handler. recv handlers cycle is =0D
not signed. Also there should be a channel argument in there somewhere.=0D
=0D
> =A0=0D
> int main()=0D
> {=0D
> =A0 raw1394handle_t handle;=0D
> =A0 int numcards;=0D
> =A0 struct raw1394_portinfo pinf[16];=0D
> =A0=A0int status;=0D
> =A0 int i;=0D
> =A0 char resp;=0D
> =A0=0D
> =A0 handle =3D raw1394_new_handle();=0D
> =A0 numcards =3D raw1394_get_port_info(handle, pinf, 16);=0D
> =A0 printf("Number of cards =3D %d\n", numcards);=0D
> =A0=0D
> =A0=A0=A0=A0=A0 for (i =3D 0; i < numcards; i++) {=0D
> =A0=A0=A0=A0=A0=A0=A0=A0=A0=A0=A0 fprintf(stdout,"=A0 nodes on bus: %2d, =
card name: %s\n", =0D
> pinf[i].nodes, pinf[i].name);=0D
> =A0=A0=A0=A0=A0 }=0D
> =A0=A0=A0=A0=A0=A0=A0=0D
> =A0 status =3D raw1394_set_port(handle, 0);=0D
> =A0 printf("Result of setting port: %d\n", status);=0D
=0D
A side note. You can use the raw1394_new_handle_on_port(aPortNumber) to =0D
basically reduce this code. To one line. Unless you really want the =0D
printf'd info.=0D
=0D
> =A0=A0 status =3D raw1394_iso_recv_init(handle, isoHandler, 1000, 4096, 1=
, =0D
> RAW1394_ISO_SPEED_200, -1);=0D
> =A0 printf("Initialized isoch receive. Status =3D %d\n, errno =3D %d\n", =
=0D
> status, errno);=0D
=0D
I don't know that I've ever actually tried 4096 as the max packet =0D
width. In fact... wait a minute, that looks like the call argument list =0D
of a xmit_init, not a recv_init. Again, surprised that would compile. =0D
Maybe you hand-scribed the code over and made a typo?=0D
=0D
> =A0=A0 status =3D raw1394_iso_recv_start(handle,-1, -1, 0);=0D
> =A0 printf("Started isoch receive. Status =3D %d\n, errno =3D %d\n", stat=
us, =0D
> errno);=0D
> =A0=0D
> =A0 printf("press c to call handler or any other key to quit\n");=0D
> =A0 while(1)=0D
> =A0=A0=A0 {=0D
> =A0=A0=A0=A0=A0 resp =3D getchar();=0D
> =A0=A0=A0=A0=A0 getchar();=0D
> =A0=A0=A0=A0=A0 if (resp =3D=3D 'c')=0D
> =A0=A0=A0=A0=A0 {=0D
> =A0=A0=A0=A0=A0 raw1394_loop_iterate(handle);=0D
> =A0=A0=A0=A0=A0 printf("Iterated\n");=0D
> =A0=A0=A0=A0=A0 }=0D
> =A0=A0=A0=A0=A0 else=0D
> =A0=A0=A0=A0=A0 exit(0);=0D
> =A0=A0=A0 }=0D
> =A0 exit(0);=0D
> }=0D
> =A0=0D
> The raw1394_get_handle returns a valid handle; raw1394_get_port_info =0D
> returns 2 cards, the right amount; and raw1394_set_port returns 0. But =0D
> raw1394_iso_recv_init returns -1 with an errno of 25 (NOTTY, =93not a =0D
> typewriter=94), and raw1394_iso_recv_start returns with an errno of 22 =0D
> (invalid parameter). Stepping through raw1394_iso_recv_init with gdb, =0D
> I found that the first ioctl is where it fails. Then, if I press c and =0D
> try to call raw1394_loop_iterate, the program stalls and never returns =0D
> or prints =93Iterated=94, even when I send isochronous packets from the =
=0D
> MCP750.=0D
=0D
loop_iterate() will block until there is 1 or more packets that can =0D
result in your handler being called. I usually precede the =0D
loop_iterate() with a preamble like this:=0D
=0D
struct pollfd dataPoll;=0D
dataPoll.fd =3D raw1394_get_fd(handle);=0D
dataPoll.events =3D POLLIN;=0D
dataPoll.revents =3D 0;=0D
=0D
if (poll(&dataPoll, 1, 5000) // 5000 is milliseconds=0D
{=0D
	raw1394_loop_iterate(handle);=0D
}=0D
else=0D
{=0D
	printf("timeout\n");=0D
}=0D
=0D
As a side note to the general list, it would be really nice if libraw =0D
supported this directly. Maybe a new loop_iterate variant... =0D
raw1394_processdata(raw1394handle_t aHandle, int32_t aMilliseconds).=0D
=0D
> =A0Would you please help me figure out what=92s wrong with this code? I =
=0D
> should also mention that I tried to run the 1394diag utility, but it =0D
> locked up, actually causing the entire kernel to stop responding, =0D
> before the GUI even appeared.=0D
>=0D
=0D
=0D
--=0D
Travis Griggs=0D
Objologist=0D
"Conference calls: the appearance of doing work without the substance =0D
thereof" -- Bruce Boyer=0D
=0D
=0D
-----------------------------------------=0D
DISCLAIMER: This email is bound by the terms and conditions described=0D
at=0D
http://www.key.net/disclaimer.htm=0D




