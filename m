Subject: Re: MPEG over 1394
References: <3EFBB8D4.4060904@access-4-free.com>
	<20030630164157.A27802@morpheus>
From: "James H. Cloos Jr." <cloos@jhcloos.com>
In-Reply-To: <20030630164157.A27802@morpheus>
Message-ID: <m37k729fxw.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="=-=-="
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  1 13:02:12 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Jens Thomsen <MisfitsPlan9@access-4-free.com>, linux1394-devel@lists.sourceforge.net

--=-=-=
Content-Type: text/plain

I needed this patch to get gcc 3.3 to compile mpegout2.cpp.

Unfortunately, I do nat have any devices I can test the
resulting executable against....

-jimC



--=-=-=
Content-Type: text/patch
Content-Disposition: attachment

--- mpegout2.cpp.~1~	2003-07-01 14:52:58.483054965 -0400
+++ mpegout2.cpp	2003-07-01 15:55:11.292283709 -0400
@@ -429,9 +429,9 @@
 // set up packet smoothing buffer
 static TSBuffer buffer(0); // input from stdin
 
-static int xmit_packet(raw1394handle_t handle, unsigned char *data,
+static enum raw1394_iso_disposition xmit_packet(raw1394handle_t handle, unsigned char *data,
 		       unsigned int *len, unsigned char *tag,
-		       unsigned char *sy, unsigned int cycle,
+		       unsigned char *sy, int cycle,
 		       unsigned int dropped)
 {
 	*len = buffer.send_iso_cycle( (struct buf_cycle*) data, cycle,

--=-=-=--




