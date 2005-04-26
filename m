Message-ID: <426E7407.6030604@key.net>
From: Russel Hill <rhill@key.net>
MIME-Version: 1.0
Subject: Zero length packet problem?
Content-Type: multipart/mixed;
	boundary="------------070609070502030006080805"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Apr 26 10:04:25 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Travis Griggs <tgriggs@key.net>, "Fazzari, Rod" <RFazzari@key.net>

This is a multi-part message in MIME format.

--------------070609070502030006080805
Content-Type: text/plain;
	charset="ISO-8859-1";
	format="flowed"
Content-Transfer-Encoding: 7bit

We've had an application running for several months

- kernel: 2.6.2
- ieee1394: 1124 (from svn)
- libraw1394: 139 (from svn).

We've just stepped up to

- kernel: 2.6.11-7
- ieee1394: 1282 (from svn)
- libraw1394: 154 (from svn).

All of our test apps work just fine, but our 'real' application is 
reporting an "Invalid argument" error in raw1394_loop_iterate. Also, 
syslog gets the following error logged.

kernel: ohci1394: fw-host0: rawiso xmit: packet 0 crosses a page boundary

I've tracked the offending behavior down to setting the length to zero 
in the sender callback (we send zero length packets every other cycle in 
our real app).  We used to be able to send zero length packets, but it 
seems we no longer can.

Does anyone know what might have changed in the last several months to 
cause this?

Does anyone know of a workaround?

Test code exhibiting the problem is attached.  This code runs fine with 
2.6.2/1124/139 combination, but fails with 2.6-11/1282/154.



-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm

--------------070609070502030006080805
Content-Type: text/x-csrc;
	name="rah.c"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="rah.c"

#include <libraw1394/raw1394.h>
#include <errno.h>
#include <stdint.h>

uint32_t count = 0;
uint32_t restart = 1;

static enum raw1394_iso_disposition isoSender(raw1394handle_t handle,
		unsigned char *data,
		uint32_t *len,
		unsigned char *tag,
		unsigned char *sy,
		int32_t cycle,
		uint32_t dropped)
{
	*sy = 0;
	*data = 0;
	*len = 0;  // make this non-zero and you won't get the "Invalid argument" error
	*tag = 0;
	if (cycle % 2 == 0)
	{
		sprintf(data, "Hello World %8u\n", count++);
		*len = strlen(data) + 2;
	}
	
	return 0;
}

void die(char *message)
{
	perror(message);
	exit(1);
}

void startXmit(raw1394handle_t handle)
{	
	raw1394_iso_stop(handle);
	raw1394_iso_shutdown(handle);
	if(raw1394_iso_xmit_init(handle,
				isoSender,
				16,
				sizeof("Hello World 12345678\n"),
				63,
				RAW1394_ISO_SPEED_400,
				4))
	{
		die("raw1394_iso_xmit_init");
	}

	if(raw1394_iso_xmit_start(handle, -1, 0))
	{
		die("raw1394_iso_xmit_start");
	}
	restart = 0;
}

int32_t resetHandler(raw1394handle_t handle, uint32_t generation)
{	
	raw1394_update_generation(handle, generation);
	restart = 1;
	return 0;
}

int32_t main(int32_t argc, char **argv)
{
	raw1394handle_t handle = raw1394_new_handle_on_port(0);
	if(!handle)
	{
		die("raw1394_new_handle");
	}

	if(raw1394_busreset_notify(handle, RAW1394_NOTIFY_ON))
	{
		die("raw1394_busreset_notify");
	}
	raw1394_set_bus_reset_handler(handle, resetHandler);

	while(1)
	{
		if (restart)
		{
			startXmit(handle);
		}
		
		if(raw1394_loop_iterate(handle))
		{
			perror("raw1394_loop_iterate");
			restart = 1;
		}
	}
	return 0;
}


--------------070609070502030006080805--




