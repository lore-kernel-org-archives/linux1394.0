Message-ID: <47A875C1.5040905@macrosystem.de>
Date: Tue, 05 Feb 2008 15:42:09 +0100
From: Kai Hofmann <khofmann@macrosystem.de>
MIME-Version: 1.0
Subject: libiec61883: bug in test-mpeg2 example program
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I tried to transmit a ts/mpeg2 stream using the example program test-mpeg2. The 
code contains a bug regarding the evaluation of the pid command line option ("-p 
pid"):

When option "-p" has been recognized in the corresponding if-clause, variable 
<pid> will be binary-ored with the value from the next argument converted to 
<int> using atoi(), but <pid> has prior been initialized to -1. Therefore, all 
values given for option "-p" will be ignored in the end, because binary-oring 
something to -1 will always be -1.

The following patch will fix that by setting pid to the value of atoi() instead 
of binary-oring it.

--- libiec61883-1.1.0.orig/examples/test-mpeg2.c	2005-09-19 05:35:32.000000000 +0000
+++ libiec61883-1.1.0/examples/test-mpeg2.c	2008-02-05 14:25:28.000000000 +0000
@@ -146,7 +146,7 @@
  			is_transmit = 0;
  			node_specified = 1;
  		} else if (strncmp (argv[i], "-p", 2) == 0) {
-			pid |= atoi (argv[++i]);
+			pid = atoi (argv[++i]);
  			is_transmit = 1;
  		} else if (strcmp (argv[i], "-") != 0) {
  			if (node_specified && !is_transmit)




-- 
Kai Hofmann




