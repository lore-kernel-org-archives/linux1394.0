Date: Fri, 22 Jun 2012 14:48:01 +0400
From: Igor Kuzmin <parafin@ximea.com>
Subject: suggestion to change 2 things in libraw1394's isochronous buffer
	handling
Message-ID: <20120622144801.47c9866a@darkhorse>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/VxyTbXYreM+52HYtgRv_Ql1"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--MP_/VxyTbXYreM+52HYtgRv_Ql1
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello!

I'm software engineer at XIMEA (www.ximea.com) responsible for Linux
support of our products. We're using libraw1394 to handle our Firewire
cameras, but we had to patch it to match our needs (see attachment).
Only 2 lines are changed: first one enables write access to receive
buffer, second - disables packet alignment (which is implemented
somewhat strange) in it. Of course it would be easier for us if these
changes will be accepted to main code base of libraw1394, so I was
wondering if this is possible. First change shouldn't harm anyone,
second one actually can save some memory (and library user can always
round max packet size himself if it's needed for some reason).
--MP_/VxyTbXYreM+52HYtgRv_Ql1
Content-Type: text/x-patch
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libraw1394-buffer.patch"

diff -ur libraw1394-2.0.7/src/fw-iso.c libraw1394-2.0.7-patched/src/fw-iso.c
--- libraw1394-2.0.7/src/fw-iso.c	2011-02-25 21:44:26.000000000 +0300
+++ libraw1394-2.0.7-patched/src/fw-iso.c	2011-10-18 16:02:13.826861271 +0400
@@ -472,7 +472,7 @@
 		prot = PROT_READ | PROT_WRITE;
 		break;
 	case FW_CDEV_ISO_CONTEXT_RECEIVE:
-		prot = PROT_READ;
+		prot = PROT_READ | PROT_WRITE;
 		break;
 	default:
 		errno = EINVAL;
@@ -490,7 +490,7 @@
 	handle->iso.xmit_handler = xmit_handler;
 	handle->iso.recv_handler = recv_handler;
 	handle->iso.buf_packets = buf_packets;
-	handle->iso.max_packet_size = round_to_power_of_two(max_packet_size);
+	handle->iso.max_packet_size = max_packet_size;
 	handle->iso.packet_phase = 0;
 	handle->iso.packet_count = 0;
 	handle->iso.packets =

--MP_/VxyTbXYreM+52HYtgRv_Ql1--



