From: Jim Westfall <jwestfall@surrealistic.net>
Subject: [patch] libiec61883 iec61883_mpeg2_[recv|xmit]_stop()
Message-ID: <20050125172211.GK762@surrealistic.net>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="t4apE7yKrX2dGgJC"
Content-Disposition: inline
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 25 09:23:02 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--t4apE7yKrX2dGgJC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Hi

Attached is a patch that makes possible to stop/start the mpeg stream 
without having to break down and rebuild iec61883_mpeg2/raw1394 objects.  
I have been using this for the past week or so without issue as part of my 
firewire input patch for mythtv. 

thanks
jim


--t4apE7yKrX2dGgJC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="iec61883_mpeg2_stop.patch"

diff -u src.orig/iec61883.h src/iec61883.h
--- src.orig/iec61883.h	2005-01-19 09:32:25.000000000 -0800
+++ src/iec61883.h	2005-01-20 13:30:52.429091600 -0800
@@ -563,6 +563,20 @@
 iec61883_mpeg2_xmit_start(iec61883_mpeg2_t mpeg2, int pid, int channel);
 
 /**
+ ** iec61883_mpeg2_recv_stop - stop receiving mpeg2 data
+ ** @mpeg2: pointer to iec61883_mpeg2 object
+ **/
+void
+iec61883_mpeg2_recv_stop (struct iec61883_mpeg2 *mpeg);
+
+/**
+ ** iec61883_mpeg2_xmit_stop - stop xmiting mpeg2 data
+ ** @mpeg2: pointer to iec61883_mpeg2 object
+ **/
+void
+iec61883_mpeg2_xmit_stop (struct iec61883_mpeg2 *mpeg);
+
+/**
  * iec61883_mpeg2_close - stop receiving or transmitting and destroy iec61883_mpeg2 object
  * @mpeg2: pointer to iec61883_mpeg2 object
  **/
diff -u src.orig/mpeg2.c src/mpeg2.c
--- src.orig/mpeg2.c	2005-01-19 09:32:25.000000000 -0800
+++ src/mpeg2.c	2005-01-20 13:28:52.644301656 -0800
@@ -192,6 +192,17 @@
 }
 
 void
+iec61883_mpeg2_recv_stop (struct iec61883_mpeg2 *mpeg)
+{
+
+	if (mpeg != NULL)  {
+		if(mpeg->get_data)
+			raw1394_iso_recv_flush (mpeg->handle);
+	}	
+	raw1394_iso_shutdown (mpeg->handle);
+}
+
+void
 iec61883_mpeg2_close (struct iec61883_mpeg2 *mpeg)
 {
 	if (mpeg != NULL) {

--t4apE7yKrX2dGgJC--



