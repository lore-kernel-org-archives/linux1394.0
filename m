From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: first shot at unified libraw1394
Date: Tue, 29 Apr 2008 00:56:03 -0400
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
In-Reply-To: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
MIME-Version: 1.0
Message-Id: <200804290056.03952.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

On Thursday 24 April 2008 02:56:39 am Dan Dennedy wrote:
> I have worked on unifying libraw1394 across legacy ieee1394 and the
> new firewire (juju). It is mostly working in preliminary tests with
> testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino. On juju,
> dvgrab and test-dv crash on exit

See Red Hat bugzilla #444354 and the patch attached to it. We're up against a new Fedora release and 
I'm on the road at the moment, so I haven't yet forwarded the patch along, but it does indeed fix the 
persistent segfault on exit from dvgrab that we'd been seeing. Never mind grabbing the attachment, 
here's the patch inlined:

diff -Naurp libraw1394-1.3.0/juju/raw1394-iso.c libraw1394-1.3.0.fix/juju/raw1394-iso.c
--- libraw1394-1.3.0/juju/raw1394-iso.c	2008-04-28 13:57:30.000000000 -0400
+++ libraw1394-1.3.0.fix/juju/raw1394-iso.c	2008-04-28 14:06:21.000000000 -0400
@@ -421,7 +421,7 @@ iso_init(raw1394handle_t handle, int typ
 	}
 
 	handle->iso.buffer =
-		mmap(NULL, buf_packets * max_packet_size,
+		mmap(NULL, buf_packets * handle->iso.max_packet_size,
 		     prot, MAP_SHARED, handle->iso.fd, 0);
 
 	if (handle->iso.buffer == MAP_FAILED) {
@@ -432,7 +432,7 @@ iso_init(raw1394handle_t handle, int typ
 	}
 
 	handle->iso.buffer_end = handle->iso.buffer + 
-		buf_packets * max_packet_size;
+		buf_packets * handle->iso.max_packet_size;
 	handle->iso.head = handle->iso.buffer;
 	handle->iso.tail = handle->iso.buffer;
 	handle->iso.first_payload = handle->iso.buffer;



-- 
Jarod Wilson
jwilson@redhat.com



