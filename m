Message-ID: <41BB46AC.3030400@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: [PATCH] nodemgr rmmod hang fix
Content-Type: multipart/mixed;
 boundary="------------070701070804080006060202"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec 11 11:14:00 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>
Cc: linux1394@modernduck.com

This is a multi-part message in MIME format.
--------------070701070804080006060202
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit

Hi List,

This patch is a slightly more complete patch to the nodemgr than the 
patch Jody McIntyre sent about a month ago.

Jody missed one situation where the serialize semaphore is not upped. I 
think it should be save to apply.

/Arne


--------------070701070804080006060202
Content-Type: text/x-patch;
 name="nodemgr.patch"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="nodemgr.patch"

*** linux-2.6.9/drivers/ieee1394/nodemgr.c	Mon Oct 18 23:54:37 2004
--- kernel-source-2.6.9/drivers/ieee1394/nodemgr.c	Sat Dec 11 20:06:17 2004
***************
*** 1489,1496 ****
  			break;
  		}
  
! 		if (hi->kill_me)
  			break;
  
  		/* Pause for 1/4 second in 1/16 second intervals,
  		 * to make sure things settle down. */
--- 1489,1498 ----
  			break;
  		}
  
! 		if (hi->kill_me){
! 			up(&nodemgr_serialize);
  			break;
+ 		}
  
  		/* Pause for 1/4 second in 1/16 second intervals,
  		 * to make sure things settle down. */
***************
*** 1514,1521 ****
  				i = 0;
  
  			/* Check the kill_me again */
! 			if (hi->kill_me)
  				goto caught_signal;
  		}
  
  		if (!nodemgr_check_irm_capability(host, reset_cycles)) {
--- 1516,1526 ----
  				i = 0;
  
  			/* Check the kill_me again */
! 			if (hi->kill_me){
! 				up(&nodemgr_serialize);
  				goto caught_signal;
+ 			}
+ 			
  		}
  
  		if (!nodemgr_check_irm_capability(host, reset_cycles)) {

--------------070701070804080006060202--



