Subject: Re: Problem with Kernel 2.4.21-rc1 - latest svn
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1051202415.1903.2774.camel@stevek>
References: <20030422212802.9705.qmail@web14003.mail.yahoo.com> 
	<1051202415.1903.2774.camel@stevek>
Message-Id: <1051208920.1903.2803.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 11:29:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Tony Spinillo <tspinillo@yahoo.com>, linux1394-user@lists.sourceforge.net, Linux1394dev <linux1394-devel@lists.sourceforge.net>

The following patch should fix the invalid parameter problem.  These
patches apply to SVN revision 902.  (Could someone with write access to
the SVN repository apply these patches?  Thanks.)

For trunk:
--- nodemgr.c~	Wed Apr 23 08:49:33 2003
+++ nodemgr.c	Thu Apr 24 11:15:41 2003
@@ -1550,7 +1550,7 @@
 		else {
 			HPSB_DEBUG("The root node is not cycle master capable; " 				   "selecting a new root node and resetting...");
-			hpsb_send_phy_config(host, host->node_id, -1);
+			hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
 			hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 		}
 	}
@@ -1583,7 +1583,7 @@
 			return 1;
 		}
 
-		hpsb_send_phy_config(host, host->node_id, -1);
+		hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
 		hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 
 		return 0;


For branches/linux-2.4 (same thing different line numbers):
--- nodemgr.c~	Wed Apr 23 08:49:33 2003
+++ nodemgr.c	Thu Apr 24 11:16:34 2003
@@ -1255,7 +1255,7 @@
 		else {
 			HPSB_DEBUG("The root node is not cycle master capable; " 				   "selecting a new root node and resetting...");
-			hpsb_send_phy_config(host, host->node_id, -1);
+			hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
 			hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 		}
 	}
@@ -1288,7 +1288,7 @@
 			return 1;
 		}
 
-		hpsb_send_phy_config(host, host->node_id, -1);
+		hpsb_send_phy_config(host, NODEID_TO_NODE(host->node_id), -1);
 		hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 
 		return 0;



On Thu, 2003-04-24 at 09:40, Steve Kinneberg wrote:
> Oops.  I think I may have spotted a problem...
> 
> On Tue, 2003-04-22 at 14:28, Tony Spinillo wrote:
> > ieee1394: Current remote IRM is not 1394a-2000 compliant, resetting...
> > ieee1394: Invalid Parameter: rootid = 65472   gapcnt = -1
> 
> The line above tells me that there is a bug in the code that's trying to
> send a PHY config packet.  rootid should be in the range of 0-62
> inclusive.  I forgot to mask off the bus number.  Sorry about that.
> 
> I'll see what I can't do about getting a patch out today to fix that (it
> should be fairly trivial).
> -- 
> Steve Kinneberg
> ACM Systems
> 3034 Gold Canal Drive
> Rancho Cordova, CA  95670
> Phone: (916) 463-7987
> Email: kinnebergsteve@acmsystems.com
> 
> 
> 
> -------------------------------------------------------
> This sf.net email is sponsored by:ThinkGeek
> Welcome to geek heaven.
> http://thinkgeek.com/sf
> _______________________________________________
> mailing list Linux1394-user@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-user
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




