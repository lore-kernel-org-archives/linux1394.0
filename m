Message-ID: <4621473D.6050209@joow.be>
Date: Sat, 14 Apr 2007 23:27:25 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: endian correctness of libiec61883
Content-Type: multipart/mixed; boundary="------------050006090700090506060707"
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

This is a multi-part message in MIME format.
--------------050006090700090506060707
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Dear all,

We copied the packet definition from the ieee61883-private.h header file 
for use in FreeBoB, and users reported compatibility issues with PPC 
architectures. After debugging we found out that the definition we used 
doesn't work. Hence that of libiec61883 won't work I guess.

The attached patch fixes this. Is libiec61883 tested on PPC?

Greets,

Pieter



--------------050006090700090506060707
Content-Type: text/x-patch;
 name="endianness.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="endianness.patch"

Index: src/iec61883-private.h
===================================================================
--- src/iec61883-private.h	(revision 75)
+++ src/iec61883-private.h	(working copy)
@@ -71,20 +71,21 @@
 
 struct iec61883_packet {
 	/* First quadlet */
-	unsigned int dbs      : 8;
 	unsigned int eoh0     : 2;
 	unsigned int sid      : 6;
+	unsigned int dbs      : 8;
 
-	unsigned int dbc      : 8;
 	unsigned int fn       : 2;
 	unsigned int qpc      : 3;
 	unsigned int sph      : 1;
 	unsigned int reserved : 2;
+	
+	unsigned int dbc      : 8;
 
 	/* Second quadlet */
-	unsigned int fdf      : 8;
 	unsigned int eoh1     : 2;
 	unsigned int fmt      : 6;
+	unsigned int fdf      : 8;
 
 	unsigned int syt      : 16;
 

--------------050006090700090506060707--



