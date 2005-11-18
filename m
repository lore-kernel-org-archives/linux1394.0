From: Jason Jesso <jesso1607@rogers.com>
Subject: libiec61883-1.0.0 compile problem
MIME-Version: 1.0
Message-Id: <200511181107.54100.jesso1607@rogers.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 18 08:15:43 2005
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have libraw1394-1.2.0 installed (no problem).  I try to build 
libiec61883-1.0.0 and get


cmp.c: In function `allocate_channel':
cmp.c:429: error: `RAW1394_MODIFY_ALLOC' undeclared (first use in this 
function)
cmp.c:429: error: (Each undeclared identifier is reported only once
cmp.c:429: error: for each function it appears in.)
cmp.c: In function `iec61883_cmp_connect':
cmp.c:512: error: `RAW1394_MODIFY_ALLOC' undeclared (first use in this 
function)
cmp.c:522: error: `RAW1394_MODIFY_FREE' undeclared (first use in this 
function)
cmp.c: In function `iec61883_cmp_reconnect':
cmp.c:825: error: `RAW1394_MODIFY_ALLOC' undeclared (first use in this 
function)
cmp.c:834: error: `RAW1394_MODIFY_FREE' undeclared (first use in this 
function)
cmp.c: In function `iec61883_cmp_disconnect':
cmp.c:1118: error: `RAW1394_MODIFY_FREE' undeclared (first use in this 
function)
make[2]: *** [cmp.lo] Error 1
make[2]: Leaving directory `/home/jason/Documents/libiec61883-1.0.0/src'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/home/jason/Documents/libiec61883-1.0.0'
make: *** [all] Error 2



