Message-ID: <46816092.10404@m1stereo.tv>
Date: Tue, 26 Jun 2007 21:53:06 +0300
From: Maksym Veremeyenko <verem@m1stereo.tv>
MIME-Version: 1.0
Subject: libiec61883 dv.c question
Content-Type: text/plain; charset=KOI8-U; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dear Developers!

Are parenthesis is forgotten is dv.c? Am i wrong?


Index: dv.c
===================================================================
--- dv.c        (revision 77)
+++ dv.c        (working copy)
@@ -189,11 +189,11 @@
                 channel,
                 dv->speed,
                 dv->irq_interval)) == 0)
-
+        {
                 dv->total_dropped = 0;
                 dv->channel = channel;
                 result = raw1394_iso_xmit_start (dv->handle, -1, 
dv->prebuffer_packets);
-
+        };
         return result;
  }




-- 
________________________________________
Maksym Veremeyenko




