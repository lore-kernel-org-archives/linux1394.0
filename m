Date: Wed, 7 Nov 2007 17:39:00 -0500
From: Jay Fenlason <fenlason@redhat.com>
Subject: [patch] try2: quiet logout errors on device removal
Message-ID: <20071107223900.GA14938@redhat.com>
References: <20071106210818.GB30452@redhat.com>
	<4730E685.4010208@s5r6.in-berlin.de>
	<4732361C.4040501@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4732361C.4040501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Nov 07, 2007 at 11:03:08PM +0100, Stefan Richter wrote:
> PS,
> I wrote:
> > We could actually suppress this error always if it was an
> > SBP2_LOGOUT_REQUEST.  I see no need to add a module parameter for this.
> 
> Would you resend the patch without the parameter?  I'd like to keep
> these things minimal.  The old ieee1394 stack for example has a number
> of module parameters which really shouldn't be there; they are there as
> workarounds for long-standing bugs or design issues.

Ok, here's an updated patch.  This one suppresses both reply timed out
and management write failed errors on LOGOUT requests.  This one's
utterly untested, but simple enough.  I added comments, because I
don't like mysteries.

Signed-off-by: Jay Fenlason <fenlason@redhat.com>

 fw-sbp2.c |   20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

--- linux-2.6.23.orig/drivers/firewire/fw-sbp2.c	2007-11-06 16:01:20.000000000 -0500
+++ linux-2.6.23/drivers/firewire/fw-sbp2.c	2007-11-07 17:32:05.000000000 -0500
@@ -540,14 +540,26 @@ sbp2_send_management_orb(struct sbp2_log
 
 	retval = -EIO;
 	if (sbp2_cancel_orbs(lu) == 0) {
-		fw_error("orb reply timed out, rcode=0x%02x\n",
-			 orb->base.rcode);
+		/*
+		 * logout requests frequently get sent to devices that aren't
+		 * there any more, resulting in extraneous error messages in
+		 * the logs.  Unfortunately, this means logout requests that
+		 * acutally fail don't get logged.
+		 */
+		if (function != SBP2_LOGOUT_REQUEST)
+			fw_error("orb reply timed out, rcode=0x%02x\n",
+				 orb->base.rcode);
 		goto out;
 	}
 
 	if (orb->base.rcode != RCODE_COMPLETE) {
-		fw_error("management write failed, rcode 0x%02x\n",
-			 orb->base.rcode);
+		/*
+		 * On device removal from the bus, sometimes the logout
+		 * request times out, sometimes it just fails.
+		 */
+		if (function != SBP2_LOGOUT_REQUEST)
+			fw_error("management write failed, rcode 0x%02x\n",
+				 orb->base.rcode);
 		goto out;
 	}
 



