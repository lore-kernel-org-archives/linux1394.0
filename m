Message-ID: <4271128B.7070400@key.net>
From: Russel Hill <rhill@key.net>
MIME-Version: 1.0
Subject: Re: Zero length packet problem?
References: <426E7407.6030604@key.net>
In-Reply-To: <426E7407.6030604@key.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 28 09:45:05 2005
Content-Type: text/plain;
	charset="ISO-8859-1";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Travis Griggs <tgriggs@key.net>

Sending zero length packets used to work, but stopped sometime in the 
last year or so.  We haven't tracked down exactly what changed to cause 
that but we did notice a problem with zero length packets in cross_bound 
(ohci1394.h).

Here's a patch for it  (this seems to have fixed the problem we've been 
having):

--- linux1394.orig/ohci1394.h   2004-12-08 16:05:57.000000000 -0800
+++ linux1394/ohci1394.h        2005-04-28 09:23:36.000000000 -0700
@@ -236,6 +236,9 @@

  static inline int cross_bound(unsigned long addr, unsigned int size)
  {
+       if (size == 0)
+               return 0;
+
         if (size > PAGE_SIZE)
                 return 1;


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described at
http://www.key.net/disclaimer.htm




