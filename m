From: =?iso-8859-1?Q?Carsten_K=FCbler?= <kuebler@ira.uka.de>
Subject: Problems with new rawISO - API.
Message-ID: <JLEJKDDDJJPLMPDKAIMOKEPPCAAA.kuebler@ira.uka.de>
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_0002_01C29526.FF4B3550"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 25 23:39:03 2002
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Linux1394-Devel@Lists. Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

This is a multi-part message in MIME format.

------=_NextPart_000_0002_01C29526.FF4B3550
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit

Hello,

I tried to use the new raw1394 iso API. I use the attached two programs from
this mailinglist.

The output of this programs are

ISOSender:
iterate
In handler
iterate

ISOGetter
Iterate
Iterate

--> no iso transmission. isodump receive no iso transmission. I think both
programs should print several times "In handler" and other informations.


This examples bases on the new API (and not on the old API
raw1394_iso_write()), but they didn't work. Maybe the examples have errors?
Are there other examples how to use iso-transmission?

Thanks
  Carsten

------=_NextPart_000_0002_01C29526.FF4B3550
Content-Type: application/octet-stream;
	name="ISOGetter.c"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="ISOGetter.c"

 #include <libraw1394/raw1394.h>=0A=
 #include <stdio.h>=0A=
 #include <errno.h>=0A=
 #include <unistd.h>=0A=
 =0A=
 int myISOGetter(raw1394handle_t handle,=0A=
 		unsigned char *data,=0A=
 		unsigned int len,=0A=
 		unsigned char channel,=0A=
 		unsigned char tag,=0A=
 		unsigned char sy,=0A=
 		unsigned int cycle,=0A=
 		unsigned int dropped)=0A=
 {=0A=
 printf("in handler\n");=0A=
 	write(STDOUT_FILENO, data, len);=0A=
 	if(dropped) printf("Dropped packets!\n");=0A=
 	return 1;=0A=
 }=0A=
 =0A=
 int main(int argc, char **argv)=0A=
 {=0A=
 	raw1394handle_t handle;=0A=
 	unsigned count =3D 0;=0A=
 =0A=
 	handle =3D raw1394_new_handle();=0A=
 	if(!handle)=0A=
 	{=0A=
 		perror("raw1394_new_handle");=0A=
 		return -1;=0A=
 	}=0A=
 =0A=
 	do=0A=
 	{=0A=
 		if (raw1394_get_port_info(handle, NULL, 0) < 0)=0A=
 		{=0A=
 			perror("raw1394_get_port_info");=0A=
 			return 1;=0A=
         }=0A=
         raw1394_set_port(handle, 0);=0A=
 	} while (errno =3D=3D ESTALE);=0A=
 =0A=
 	if(errno)=0A=
 	{=0A=
 		perror("raw1394_set_port");=0A=
 		return 1;=0A=
 	}=0A=
 =0A=
 	if(raw1394_iso_recv_init(handle,=0A=
 				myISOGetter,=0A=
 				2000,=0A=
 				sizeof("Hello World 12345678\n"),=0A=
 				63,=0A=
 				1000))=0A=
 	{=0A=
 		perror("raw1394_iso_recv_init");=0A=
 		return 1;=0A=
 	}=0A=
 =0A=
 	if(raw1394_iso_recv_start(handle, -1))=0A=
 	{=0A=
 		perror("raw1394_iso_recv_start");=0A=
 		return 1;=0A=
 	}=0A=
 	=0A=
 	while(1)=0A=
 	{=0A=
 printf("Iterate\n");=0A=
 		if(raw1394_loop_iterate(handle))=0A=
 		{=0A=
 			perror("raw1394_loop_iterate");=0A=
 			return 1;=0A=
 		}=0A=
 	}=0A=
 	return 0;=0A=
 }=0A=
 =0A=
 =0A=
 =0A=

------=_NextPart_000_0002_01C29526.FF4B3550
Content-Type: application/octet-stream;
	name="ISOPutter.c"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: attachment;
	filename="ISOPutter.c"

 #include <libraw1394/raw1394.h>=0A=
 #include <stdio.h>=0A=
 #include <errno.h>=0A=
 =0A=
 unsigned int count =3D 0;=0A=
 =0A=
 int myISOSender(raw1394handle_t handle,=0A=
 		unsigned char *data,=0A=
 		unsigned int *len,=0A=
 		unsigned char *tag,=0A=
 		unsigned char *sy,=0A=
 		unsigned int cycle,=0A=
 		unsigned int dropped)=0A=
 {=0A=
 printf("In handler\n");=0A=
 	sprintf(data, "Hello World %08X\n", count++);=0A=
 	*len =3D sizeof("Hello World 12345678\n");=0A=
 	*tag =3D 1;=0A=
 	*sy =3D 0;=0A=
 	if(dropped) printf("Dropped packets!\n");=0A=
 	return 1;=0A=
 }=0A=
 =0A=
 int main(int argc, char **argv)=0A=
 {=0A=
 	raw1394handle_t handle;=0A=
 	int e;=0A=
	char string[100];=0A=
=0A=
 	handle =3D raw1394_new_handle();=0A=
 	if(!handle)=0A=
 	{=0A=
 		perror("raw1394_new_handle");=0A=
 		return -1;=0A=
 	}=0A=
 =0A=
 	do=0A=
 	{=0A=
 		if (raw1394_get_port_info(handle, NULL, 0) < 0)=0A=
 		{=0A=
 			perror("raw1394_get_port_info");=0A=
 			return 1;=0A=
         }=0A=
         raw1394_set_port(handle, 0);=0A=
 	} while (errno =3D=3D ESTALE);=0A=
 =0A=
 	if(errno)=0A=
 	{=0A=
 		perror("raw1394_set_port");=0A=
 		return 1;=0A=
 	}=0A=
 =0A=
 	if(raw1394_iso_xmit_init(handle,=0A=
 				myISOSender,=0A=
 				2000,=0A=
 				sizeof("Hello World 12345678\n"),=0A=
 				63,=0A=
 				RAW1394_ISO_SPEED_100,=0A=
 				-1))=0A=
 	{=0A=
 		perror("raw1394_iso_xmit_init");=0A=
 		return 1;=0A=
 	}=0A=
	e=3Draw1394_iso_xmit_start(handle, 0, 50);=0A=
 	if(e !=3D 0)=0A=
 	{=0A=
	  sprintf(string, "raw1394_iso_xmit_start %d", e);=0A=
 		perror(string);=0A=
 		return 1;=0A=
 	}=0A=
 	=0A=
 	while(1)=0A=
 	{=0A=
 printf("iterate\n");=0A=
 		if(raw1394_loop_iterate(handle))=0A=
 		{=0A=
 			perror("raw1394_loop_iterate");=0A=
 			return 1;=0A=
 		}=0A=
 	}=0A=
 	return 0;=0A=
 }=0A=
 =0A=

------=_NextPart_000_0002_01C29526.FF4B3550--




