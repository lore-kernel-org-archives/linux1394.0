From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Announce: Nosy, pcilynx based IEEE1394 sniffer
References: <3F30083B.2030203@bitplanet.net> <200308061437.21903.fgretief@sun.ac.za> <200308070650.00178.bhards@bigpond.net.au>
In-Reply-To: <200308070650.00178.bhards@bigpond.net.au>
MIME-Version: 1.0
Content-Type: Multipart/Mixed;
  boundary="Boundary-00=_hFkM/W6PogH8Wqp"
Message-Id: <200308071409.05072.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 05:10:05 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--Boundary-00=_hFkM/W6PogH8Wqp
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hello Brad,

On Wednesday 06 August 2003 22:49, you wrote:
> On Wed, 6 Aug 2003 22:37 pm, Francois Retief wrote:
> > Attached is a patch for ethereal 0.9.6 that add a plug-in for IEEE 1394
> > packets.  The plug-in was a first attempt and was only used to display
> > iso packets.  I used the isodump program from libraw1394 to capture an
> > iso stream and converted the file to a wiretap file format.  Ethereal was
> > then used to view the raw iso packets.  Unfortunately, I never completed
> > the exercise do to other commitments.
>
> I'll take a look, with intent to get it in Ethereal.
>
> Can you send me a capture file?
>
> Brad

I don't have a capture file handy, but attached is the patch for dumpiso that 
I used to create the capture files.  It uses the PCAP library (not wiretap) to 
store the packets in the correct file format.  

Cheers
  Francois 

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University

--Boundary-00=_hFkM/W6PogH8Wqp
Content-Type: text/x-diff;
  charset="iso-8859-1";
  name="dumpiso.pcap.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="dumpiso.pcap.patch"

Index: tools/dumpiso.c
===================================================================
--- tools/dumpiso.c	(revision 129)
+++ tools/dumpiso.c	(working copy)
@@ -4,9 +4,11 @@
 #include <getopt.h>
 #include <errno.h>
 #include <fcntl.h>
+#include <time.h>
 
 #include "../src/raw1394.h"
 
+#include <pcap.h>
 
 u_int64_t listen_channels;
 unsigned long which_port;
@@ -155,37 +157,35 @@
                 perror("dumpfile open");
                 exit(1);
         }
-        
+
         ftruncate(file, 0);
         write_header();
 }
 
+static pcap_dumper_t *dumper;
+
 int iso_packet_handler(raw1394handle_t handle, int channel, size_t length,
                        quadlet_t *data)
 {
-        int ret;
         static unsigned int count;
+        struct pcap_pkthdr pkthdr;
 
         count++;
         fprintf(stderr, "\r%u", count);
         fflush(stderr);
 
-        while (length) {
-                ret = write(file, data, length);
-                if (ret < 0) {
-                        perror("data write");
-                        exit(1);
-                }
+        // XXX: What about channel?
+        gettimeofday(&pkthdr.ts, NULL);
+        pkthdr.caplen = length;
+        pkthdr.len = length;
+        pcap_dump((unsigned char *)dumper, &pkthdr, (unsigned char *)data);
 
-                length -= ret;
-                data = (quadlet_t *)(((char *)data) + ret);
-        }
-
         return 0;
 }
 
 int main(int argc, char **argv)
 {
+        pcap_t *p;
         raw1394handle_t handle;
         int i;
 
@@ -219,8 +219,20 @@
                 exit(1);
         }
 
-        open_dumpfile();
+        p = pcap_open_dead(DLT_NULL, 2048);
+        if (p == NULL) {
+            fprintf(stderr, "Out of memory\n");
+            exit(2);
+        }
 
+        if (!filename || !filename[0]) filename = "-";
+        dumper = pcap_dump_open(p, filename);
+        if (dumper == NULL) {
+            fprintf(stderr, "%s(): pcap_dump_open: %s\n",
+              __FUNCTION__, pcap_geterr(p));
+            exit(3);
+        }
+
         for (i = 0; i < 64; i++) {
                 if (!(listen_channels & 1ULL << i)) continue;
 
@@ -232,5 +244,6 @@
            signal handlers. */
         while (!done) raw1394_loop_iterate(handle);
 
+        pcap_dump_close(dumper);
         return 0;
 }

Index: tools/Makefile.am
===================================================================
--- tools/Makefile.am	(revision 129)
+++ tools/Makefile.am	(working copy)
@@ -2,3 +2,6 @@
 # testlibraw
 bin_PROGRAMS = testlibraw sendiso dumpiso
 LDADD = ../src/libraw1394.la
+
+dumpiso_CFLAGS= -I/usr/include/pcap
+dumpiso_LDADD = -lpcap ../src/libraw1394.la

--Boundary-00=_hFkM/W6PogH8Wqp--




