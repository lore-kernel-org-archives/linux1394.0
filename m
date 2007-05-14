Message-ID: <4647F044.8000909@vandrovec.name>
Date: Sun, 13 May 2007 22:14:44 -0700
From: Petr Vandrovec <petr@vandrovec.name>
MIME-Version: 1.0
Subject: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT code
References: <20070507021447.GA22197@vana.vc.cvut.cz>
	<200705102258.46443.dan@dennedy.org>
In-Reply-To: <200705102258.46443.dan@dennedy.org>
Content-Type: multipart/mixed; boundary="------------030803040108040403050604"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------030803040108040403050604
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Dan Dennedy wrote:
> On Sunday 06 May 2007 19:14, Petr Vandrovec wrote:
>> This patch makes raw1394 in current Linux git tree (2.6.21-1570) usable to
>> 32bit applications running on 64bit kernel (tested on i386 app using x86_64
>> kernel).  I had to make following changes:
> 
> I just wanted to let you know that I am reviewing and testing it.

Hello,
   while playing with libiec61883 I've noticed that async_send is broken 
because it was doing copy_from_user(...., packet->data_size) before 
packet->data_size was set to any useful value.  It got broken when 
packet->allocated_data_size got introduced, as hpsb_alloc_packet does 
not set packet->data_size anymore.  Patch attached.

   Sorry if it was already discussed, I did not subscribe to 
linux1394-devel yet.  Maybe I should...
						Thanks,
							Petr Vandrovec

Signed-off-by: Petr Vandrovec <petr@vandrovec.name>


--------------030803040108040403050604
Content-Type: text/plain;
 name="fw2"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="fw2"

--- linux-2.6.22-rc1-7059/drivers/ieee1394/raw1394.c.orig	2007-05-13 16:12:27.000000000 -0700
+++ linux-2.6.22-rc1-7059/drivers/ieee1394/raw1394.c	2007-05-13 21:55:33.000000000 -0700
@@ -936,6 +936,7 @@
 	struct hpsb_packet *packet;
 	int header_length = req->req.misc & 0xffff;
 	int expect_response = req->req.misc >> 16;
+	size_t data_size;
 
 	if (header_length > req->req.length || header_length < 12 ||
 	    header_length > FIELD_SIZEOF(struct hpsb_packet, header)) {
@@ -945,7 +946,8 @@
 		return sizeof(struct raw1394_request);
 	}
 
-	packet = hpsb_alloc_packet(req->req.length - header_length);
+	data_size = req->req.length - header_length;
+	packet = hpsb_alloc_packet(data_size);
 	req->packet = packet;
 	if (!packet)
 		return -ENOMEM;
@@ -960,7 +962,7 @@
 
 	if (copy_from_user
 	    (packet->data, int2ptr(req->req.sendb) + header_length,
-	     packet->data_size)) {
+	     data_size)) {
 		req->req.error = RAW1394_ERROR_MEMFAULT;
 		req->req.length = 0;
 		queue_complete_req(req);
@@ -974,7 +976,7 @@
 	packet->host = fi->host;
 	packet->expect_response = expect_response;
 	packet->header_size = header_length;
-	packet->data_size = req->req.length - header_length;
+	packet->data_size = data_size;
 
 	req->req.length = 0;
 	hpsb_set_packet_complete_task(packet,

--------------030803040108040403050604--




