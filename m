From: "Nicolas Turro" <Nicolas.Turro@inrialpes.fr>
Subject: raw1394 recv minimal example ?
Date: Fri, 2 Feb 2007 17:00:06 +0100
Message-ID: <20070202170006812.00000003564@rodal>
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, "linux1394-user@lists.sourceforge.net" <linux1394-user@lists.sourceforge.net>

Hi, i am trying to use raw1394 to recv packets from a camera, but cannot ge=
t anything. Is there a minimal example somewhere ?

Here is my attempt :

#include <libraw1394/raw1394.h>
#include <errno.h>
#define MAXPORTS 6
// compile with
// gcc -o useraw -lraw1394 useraw.c


enum raw1394_iso_disposition isoHandler(raw1394handle_t handle,
       	unsigned char *data,
       	unsigned int *len,
	unsigned char channel,
	unsigned char tag,
	unsigned char sy,
	unsigned int cycle,
	unsigned int dropped)
 {
     printf("Iso packet received! Length %d, first quad %.8x\n", *len,=20
 *data);
     return RAW1394_ISO_OK;
 }

int main(){

  raw1394handle_t raw1394_h;
  struct raw1394_portinfo pinf[6];
  int nports,i,status;
  char resp;

  if(!(raw1394_h =3D raw1394_new_handle())) {
    perror("Device1394::open_input: raw1394_get_handle");
             return 1;
	}
=20
  nports=3Draw1394_get_port_info(raw1394_h, pinf, MAXPORTS);

  printf("%d ports found :\n",nports);
  for (i=3D0; i< nports; i++)
	printf(" port %d: nodecount %d name %s \n",i,pinf[i].nodes,pinf[i].name);

  if(raw1394_set_port(raw1394_h, 1) < 0) {
    perror("Device1394::open_input: raw1394_set_port");
    raw1394_destroy_handle(raw1394_h);
    return 1;
  }


  status =3D raw1394_iso_recv_init (raw1394_h,isoHandler ,10, 4096, 0,RAW13=
94_DMA_BUFFERFILL, -1);
 printf("Receive init. Status =3D %d\n, errno =3D %d\n", status,  errno);

  status =3D raw1394_iso_recv_start(raw1394_h,-1, -1, 0);
  printf("Started isoch receive. Status =3D %d\n, errno =3D %d\n", status, =
 errno);
=20=20
   while(1)
     {
       raw1394_loop_iterate(raw1394_h);
       printf("Iterated\n");

     }

  return 0;
}


Result :

2 ports found :
 port 0: nodecount 2 name ohci1394=20
 port 1: nodecount 1 name ohci1394=20
Receive init. Status =3D 0
, errno =3D 0
Started isoch receive. Status =3D 0
, errno =3D 0

isoHandler is never called... :(

Any ideas ?

Nicolas






