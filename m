From: Ben Collins <bcollins@debian.org>
Subject: Re: New Oops at boot with 2.6.3-mm1
Message-ID: <20040218230848.GB456@phunnypharm.org>
References: <1077143358.2731.57.camel@mischief.mahonia.com> <20040218145449.513a54b2.akpm@osdl.org>
Mime-Version: 1.0
In-Reply-To: <20040218145449.513a54b2.akpm@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 18 15:29:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Morton <akpm@osdl.org>
Cc: mark@mahonia.com, linux1394-devel@lists.sourceforge.net

On Wed, Feb 18, 2004 at 02:54:49PM -0800, Andrew Morton wrote:
> 
> Ben, 2.6.3-mm1 is using your 1394 tree as of about twenty hours ago.

Give this patch a try:


===== drivers/ieee1394/sbp2.c 1.53 vs edited =====
--- 1.53/drivers/ieee1394/sbp2.c	Tue Feb 17 07:47:23 2004
+++ edited/drivers/ieee1394/sbp2.c	Wed Feb 18 18:07:42 2004
@@ -808,7 +808,8 @@
 
 	hi = hpsb_get_hostinfo(&sbp2_highlevel, host);
 
-	scsi_block_requests(hi->scsi_host);
+	if (hi)
+		scsi_block_requests(hi->scsi_host);
 }
 
 

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
WatchGuard - http://www.watchguard.com/



