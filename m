From: Dan Maas <dmaas@maasdigital.com>
Subject: rawiso update & documentation
Message-ID: <20021025233437.A15431@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Oct 25 20:35:06 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all - I'm making very good progress on rawiso.

I need to tweak a few minor things with the implementation, but I
think the API is basically done now.

I have looked at the PCILynx documentation and I don't see any
problems with supporting the API. (I don't immediately see how to do
start-on-cycle, but I'm sure it's possible given the enormous
flexibility of the chipset...)

I have changed from an event-loop API to a callback API, to fit in
better with the other parts of libraw1394.

I've written a chapter for the libraw1394 documentation on the new
API. You can see it on my webserver here:

http://dcine.dyndns.org/stuff/libraw1394-doc/

(see chapter 4: Isochronous Transmission and Reception)


To help with reading the docs, here is the complete rawiso API:

typedef int (*raw1394_iso_xmit_handler_t)(raw1394handle_t,
					  unsigned char *data,
					  unsigned int *len,
					  unsigned char *tag,
					  unsigned char *sy,
					  unsigned int cycle,
					  unsigned int dropped);
	
typedef int (*raw1394_iso_recv_handler_t)(raw1394handle_t,
					  unsigned char *data,
					  unsigned int len,
					  unsigned char channel,
					  unsigned char tag,
					  unsigned char sy,
					  unsigned int cycle,
					  unsigned int dropped);
	
int raw1394_iso_xmit_init(raw1394handle_t handle,
			  raw1394_iso_xmit_handler_t handler,
			  unsigned int buf_packets,
			  unsigned int max_packet_size,
			  int channel,
			  enum raw1394_iso_speed speed,
			  int irq_interval);

int raw1394_iso_recv_init(raw1394handle_t handle,
			  raw1394_iso_recv_handler_t handler,
			  unsigned int buf_packets,
			  unsigned int max_packet_size,
			  int channel,
			  enum raw1394_iso_speed speed,
			  int irq_interval);


int raw1394_iso_xmit_start(raw1394handle_t handle, int start_on_cycle,
			   unsigned int prebuffer_packets);
	
int raw1394_iso_recv_start(raw1394handle_t handle, int start_on_cycle);
	
void raw1394_iso_stop(raw1394handle_t handle);
void raw1394_iso_shutdown(raw1394handle_t handle);


Regards,
Dan



