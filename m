Subject: Re: [PATCH 05/11] firewire: cdev: add ioctls for isochronous
	resource management
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <4967C90B.9090606@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.c425621dbf524825@s5r6.in-berlin.de>
	<1231404355.18613.68.camel@localhost.localdomain>
	<4965D58E.1050606@s5r6.in-berlin.de>
	<1231531501.3434.9.camel@localhost.localdomain>
	<4967B0E7.6090309@s5r6.in-berlin.de>
	<1231537335.3363.3.camel@localhost.localdomain>
	<4967C90B.9090606@s5r6.in-berlin.de>
Date: Fri, 09 Jan 2009 16:20:31 -0800
Message-Id: <1231546831.3674.5.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2009-01-09 at 23:00 +0100, Stefan Richter wrote:
> David Moore wrote:
> > The attached code will cause the crash for me pretty reliably after
> > about 5-6 runs.  This is with 2.6.28 test branch.
> 
> Not yet for me.  I'll recompile my kernel with all debug options off;
> maybe it's a relativistic bug.

Okay, I think I found it.  It's a memory clearing problem in
idr_remove_all().  Specifically, idr_remove_all() should be clearing
some idr data structures before returning them to the idr free list but
it's not.

Because the idr kmem_cache is persistent, that's why different
instantiations of the firewire client would interact with each other.

Here's a workaround while I work on a patch to idr.c.  Stefan, can you
confirm that this fixes it for you also?


From: David Moore <dcm@acm.org>
Subject: [PATCH] Workaround bug in idr_remove_all()

Purposefully clear new memory allocated by the idr API to workaround a
bug in idr_remove_all.

Signed-off-by: David Moore <dcm@acm.org>
---
 drivers/firewire/fw-cdev.c |    2 +-
 1 files changed, 1 insertions(+), 1 deletions(-)

diff --git a/drivers/firewire/fw-cdev.c b/drivers/firewire/fw-cdev.c
index 257b0c7..be59c6d 100644
--- a/drivers/firewire/fw-cdev.c
+++ b/drivers/firewire/fw-cdev.c
@@ -402,7 +402,7 @@ static int add_client_resource(struct client
*client,
 	int ret;
 
  retry:
-	if (idr_pre_get(&client->resource_idr, gfp_mask) == 0)
+	if (idr_pre_get(&client->resource_idr, gfp_mask | __GFP_ZERO) == 0)
 		return -ENOMEM;
 
 	spin_lock_irqsave(&client->lock, flags);
-- 
1.6.0.6






