Subject: Re: [PATCH 3/3] firewire: Consolidate packet-per-buffer payloads
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
References: <1219726887.9741.32.camel@pisces.mit.edu>
	<48CB7A60.3080506@s5r6.in-berlin.de>
	<1221325864.3323.3.camel@pisces.mit.edu>
	<tkrat.2eedbb9259a61414@s5r6.in-berlin.de>
	<tkrat.aa8558dbdb641280@s5r6.in-berlin.de>
Date: Sat, 13 Sep 2008 16:25:10 -0700
Message-Id: <1221348310.3323.20.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2008-09-13 at 22:06 +0200, Stefan Richter wrote:
> > David Moore wrote:
> >> Okay -- could you run that through gdb and get a backtrace?
> 
> #0  0xb7c24e7c in memcpy () from /lib/libc.so.6
> #1  0xb7f09559 in dv_fb_recv (
>     data=0xb0977a08 "K?4c????\224W[\017??\201]jA????h\207Q??\210L?\\\005\030\t)?\201???\213V?", len=480, dropped=0, callback_data=0xb0977a08) at dv.c:317

Thanks for all the debugging info Stefan.

In short, the segfault is due to the fact that libiec61883 is parsing
the contents of the DV payload, but since there is some corruption of
the payload, libiec61883 crashes.  (As an aside, libiec61883 would
probably benefit from some error checking before trusting the contents
of the payload to compute memory offsets).

As for the root cause of this problem, I have a theory.  The good news
is that you aren't getting kernel panics.  I believe this is an issue
with the semantics of the juju ISO API.

I've included a patch against libraw1394-2.0.0 that will help me confirm
my theory.  Note that the patch is not a proposed fix, but merely tests
my theory.  Please apply this to your libraw1394 and run dvgrab against
the patched libraw1394 with a OHCI 1.0 controller AND all 3 of my kernel
patches.  That is the configuration that crashed for you before.

If my theory is correct, the previously crashing configuration will
start working (and the previously working configurations will produce
undefined results, probably a crash).

Also, there will be some additional debugging output to stdout of
dvgrab.  Please send this back to me.

Thanks again Stefan for taking the time to test my patches.

Hopefully this last test will make the next course of action clear.

Regards,
David

--- libraw1394-2.0.0/src/fw-iso.c.orig	2008-09-13 15:49:05.000000000 -0700
+++ libraw1394-2.0.0/src/fw-iso.c	2008-09-13 16:06:24.000000000 -0700
@@ -159,6 +159,7 @@ flush_recv_packets(raw1394handle_t handl
 	quadlet_t header, *p, *end;
 	unsigned int len, cycle, dropped;
 	unsigned char channel, tag, sy;
+	unsigned char *tail = fwhandle->iso.tail;
 
 	p = interrupt->header;
 	end = (void *) interrupt->header + interrupt->header_length;
@@ -173,8 +174,13 @@ flush_recv_packets(raw1394handle_t handl
 		channel = (header >> 8) & 0x3f;
 		sy = header & 0x0f;
 
-		d = fwhandle->iso.recv_handler(handle, fwhandle->iso.tail, len,
+		d = fwhandle->iso.recv_handler(handle, tail, len,
 					     channel, tag, sy, cycle, dropped);
+		tail += len;
+		if (len != fwhandle->iso.max_packet_size)
+			printf("packet, %d < %d, cycle %d of %d\n",
+					len, fwhandle->iso.max_packet_size,
+					cycle, interrupt->cycle);
 		if (d != RAW1394_ISO_OK)
 			/* FIXME: we need to save the headers so we
 			 * can restart this loop. */





