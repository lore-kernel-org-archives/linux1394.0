From: Ben Collins <bcollins@debian.org>
Subject: Re: 2.5.67-mm3: Bad: scheduling while atomic with IEEE1394 then hard freeze ( lockup on CPU0)
Message-ID: <20030417051137.GA2528@phunnypharm.org>
References: <20030416000501.342c216f.philippe.gramoulle@mmania.com> <20030415160530.2520c61c.akpm@digeo.com> <20030416004933.GI16706@phunnypharm.org> <20030416184528.19c20372.philippe.gramoulle@mmania.com> <1050514375.589.1843.camel@stevek> <20030417003031.2b603167.philippe.gramoulle@mmania.com> <20030416224800.A706@morpheus>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="mYCpIKhGyMATD0i+"
Content-Disposition: inline
In-Reply-To: <20030416224800.A706@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 16 22:20:04 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Philippe Gramoull? <philippe.gramoulle@mmania.com>, Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

--mYCpIKhGyMATD0i+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Apr 16, 2003 at 10:48:00PM -0400, Dan Maas wrote:
> > Since then, i only got these "reset storms" versions over versions.
> 
> Jim Radford's nodemgr back-off patch fixes the reset storms, for me at
> least. (check the list archives, he posted it a few weeks ago).
> 
> It should definitely be applied, but I would hold off until we fix the
> nodemgr crash bug, since Jim's patch masks (but does not eliminate) it.
> I'd rather force people to deal with the nodemgr crash :)
> 
> (if nobody picks up the torch on nodemgr, I'll try myself in a few
> days - I'm too busy now but boy I want it FIXED! :)

This was too easy. The attached patch is commited as r868.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/

--mYCpIKhGyMATD0i+
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="nodemgr.diff"

Index: nodemgr.c
===================================================================
--- nodemgr.c	(revision 867)
+++ nodemgr.c	(working copy)
@@ -830,17 +830,18 @@
 
 static void nodemgr_free_unit_directories(struct node_entry *ne)
 {
-	struct list_head *lh;
+	struct list_head *lh, *next;
 	struct unit_directory *ud;
 
-	lh = ne->unit_directories.next;
-	while (lh != &ne->unit_directories) {
+	list_for_each_safe(lh, next, &ne->unit_directories) {
 		ud = list_entry(lh, struct unit_directory, node_list);
-		lh = lh->next;
+
 		if (ud->driver && ud->driver->disconnect)
 			ud->driver->disconnect(ud);
+
 		nodemgr_release_unit_directory(ud);
 		nodemgr_call_policy("remove", ud);
+
 		list_del(&ud->driver_list);
 		kfree(ud);
 	}

--mYCpIKhGyMATD0i+--



