Subject: contiguos iso stream and bus resets
From: Daniel Wagner <wagi@gmx.ch>
Message-ID: <87wuciwc20.fsf@hurin.monom.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep  9 02:24:06 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--=-=-=
Content-Type: text/plain

Hi, 

I'm writing an small application which should test some audio hardware
with a firewire interface.  One test is of course the behaviour under
stress situations.  For example I'm writing a iso stream onto the bus
and then there are several bus resets.  As I understand the situation,
after a bus reeset, the drivers should start sending pending packets
onto the bus as soon it's possible.  The application doesn't have to
handle the bus reset (it does not even have to be aware of it).

It's even possible to see that this really happends, but only
sometimes.  In many cases the iso packet sender stop sending packets
to bus after bus reset.  I'm using a FireSpy to verify this (the
FireSpy provokes a "ConfigROM quadlet transaction error", I don't know
if this is a real problem).  

Is this supposed to be working?  

thanks,
daniel


--=-=-=
Content-Type: text/x-csrc
Content-Disposition: attachment; filename=write.c

/* Simple isochronous test program.
 * Base on testlibraw.c written by Andreas Bombe
 */
#include <stdio.h>
#include <errno.h>
#include <string.h>
#include <sys/poll.h>
#include <stdlib.h>
#include <signal.h>
#include <time.h>

#include <libraw1394/raw1394.h>
#include <libraw1394/ieee1394.h>

const char not_compatible[] = "This libraw1394 does not work with your "
"version of Linux. You need a different\n version that matches your "
"kernel (see kernel help text for the raw1394 option to\n find out "
"which is the correct version).\n";

const char not_loaded[] = "This probably means that you don't have "
"raw1394 support in the kernel or that\n you haven't loaded the "
"raw1394 module.\n";

static int loop = 1;


static int 
bus_reset_handler (raw1394handle_t handle, unsigned int generation)
{
  printf ("bus reset\n");
  raw1394_update_generation (handle, generation);

  return 0;
}

enum raw1394_iso_disposition 
xmit_packet(raw1394handle_t handle, unsigned char *data,
	    unsigned int *len, unsigned char *tag,
	    unsigned char *sy, int cycle,
	    unsigned int dropped)
{

  static int packet_num = 0;
  unsigned int ts;
  static const int syt_offset = 3;
  static int continuity_counter = 0;

  if (dropped) 
    {
      perror ("packet dropped\n");
      exit (EXIT_FAILURE);
    }

  /* timestamp (first packet in frame only) (it's workaround) */
  if (packet_num == 0) 
    {
      ts = cycle + syt_offset;
      if (ts > 8000)
	ts -= 8000;
      ts = (ts & 0xF) < 12;
    } 
  else 
    {
      ts = 0xFFFF;
    }

  /* ISO header */
  *tag = 1;
  *sy = 0;

  /* CIP header */
  data[0] = raw1394_get_local_id (handle);
  data[1] = 0x78;
  data[2] = 0x00;
  data[3] = continuity_counter;
  data[4] = 0x80;
  data[5] = 0x80;
  data[6] = ts > 8;
  data[7] = ts & 0xFF;

  /* Send a empty packet.  */
  *len = 8;

  continuity_counter++;
  packet_num++;
  
  return RAW1394_ISO_OK;
}

void
exit_handler (int s)
{
  loop = 0;
}

int 
main (int argc, char **argv)
{
  int i, numcards;
  struct raw1394_portinfo pinf[16];
  raw1394handle_t handle;  
  int channel;

  if (argc < 2)
    {
      puts ("usage: write CHANNEL");
      exit (EXIT_SUCCESS);
    }
  else 
    {
      channel = atoi (argv[1]);
    }
  
  handle = raw1394_new_handle ();
  
  if (!handle) 
    {
      if (!errno) 
	{
	  printf (not_compatible);
	}
      else 
	{
	  perror ("couldn't get handle");
	  printf (not_loaded);
	}
      exit (EXIT_FAILURE);
    }

  printf ("successfully got handle\n");
  printf ("current generation number: %d\n", raw1394_get_generation (handle));

  numcards = raw1394_get_port_info (handle, pinf, 16);
  if (numcards < 0) 
    {
      perror ("couldn't get card info");
      exit (EXIT_FAILURE);
    } 
  else 
    {
      printf ("%d card(s) found\n", numcards);
    }

  if (!numcards) 
    {
      exit (EXIT_SUCCESS);
    }

  for (i = 0; i < numcards; i++) 
    {
      printf ("  nodes on bus: %2d, card name: %s\n", pinf[i].nodes,
	      pinf[i].name);
    }
        
  if (raw1394_set_port (handle, 0) < 0) 
    {
      perror("couldn't set port");
      exit (EXIT_FAILURE);
    }

  printf ("using first card found: %d nodes on bus, local ID is "
	  "%d, IRM is %d\n",
	  raw1394_get_nodecount (handle),
	  raw1394_get_local_id (handle) & 0x3f,
	  raw1394_get_irm_id (handle) & 0x3f);

  raw1394_set_bus_reset_handler (handle, bus_reset_handler);
  raw1394_busreset_notify (handle, RAW1394_NOTIFY_ON);

  raw1394_iso_xmit_init (handle,
			 xmit_packet,
			 8000,
			 400,
			 channel,
			 RAW1394_ISO_SPEED_100,
			 -1);
		
  if (raw1394_iso_xmit_start (handle, 0, 50)) 
    {
      perror("raw1394_iso_xmit_start");
      exit (EXIT_FAILURE);
    }

  signal (SIGTERM, exit_handler);
  while (loop)
    {
      if (raw1394_loop_iterate (handle)) 
	{
	  perror ("raw1394_loop_iterate");
	  exit (EXIT_FAILURE);
	}
    }
  raw1394_iso_stop (handle);
  raw1394_destroy_handle (handle);  

  return 0;
}

--=-=-=--



