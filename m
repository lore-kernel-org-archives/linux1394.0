Subject: Re: PATCH: Add GASP support
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030226212011.GZ3919@phunnypharm.org>
References: <1046286381.20328.1791.camel@stevek>
	<20030226195449.GX3919@phunnypharm.org>
	<1046290340.20328.1800.camel@stevek>
	<20030226204934.GY3919@phunnypharm.org> 
	<20030226212011.GZ3919@phunnypharm.org>
Message-Id: <1046296231.20328.1826.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 26 13:51:20 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-02-26 at 13:20, Ben Collins wrote:
> > 
> > Well, I could still use video1394 with the patch. Problem is that it is
> > impossible for nodemgr to successfully probe devices with your patch
> > applied (I backed out your patch and things went back to normal). It
> > always complains about a quadlet transaction error.
> > 
> 
> I moved the irm duties call to after the node_probe call in knodemgrd.
> This seems to have fixed my problem.

When you got the transaction error, which node was the IRM?  If your
Linux box was not the IRM, it will check the IRM node with a read
request to the broadcast channel on the IRM node.  If that node does not
have a broadcast channel, I wonder if that may be the cause of your
transaction error.

I don't think that moving irm_duties to after the probe will cause any
problems.  It only delays when all the other nodes are notified of the
broadcast channel being valid.

Actually, I just looked a little closer to the nodemgr changes and I
have a bug in check_root_capability.  When it does the reset because the
current IRM node is less capable than we are, it should pass
LONG_RESET_FORCE_ROOT instead of "1".  This may also be part of the
problem as the remote IRM may not have the broadcast channel my change
checks for and keeps issuing a bus reset without forcing itself to
become the root node and the remote IRM node keep coming up as the root
node.

Here's the change to nodemgr.c in patch format:

--- nodemgr.c~	Tue Feb 25 16:57:53 2003
+++ nodemgr.c	Wed Feb 26 13:42:44 2003
@@ -1248,7 +1248,7 @@
 		/* The root node does not have a valid BROADCAST_CHANNEL
 		 * register and we do, so reset the bus with force_root set */
 		HPSB_INFO("remote root node does not have a valid BROADCAST_CHANNEL
register, resetting...");
-		hpsb_reset_bus(host, 1);
+		hpsb_reset_bus(host, LONG_RESET_FORCE_ROOT);
 		return 1;
 	}
 	return 0;


Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




