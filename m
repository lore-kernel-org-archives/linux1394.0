Subject: nodemgr.c fix
From: "Scott D. Weber" <sdw3@lehigh.edu>
Message-Id: <1050615081.211.14.camel@firebird>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 17 14:31:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I hope I'm posting this in the proper place and that I'm not out of line
doing so.  If I am, I apologize, and please ignore my email.

I have located what I believe to be a small bug in nodemgr.c.  When
reading the config rom into the unit directory quadlets array, the infop
pointer is incremented incorrectly.

In nodemgr_scan_unit_directory(), count is incremented only in the
default: clause of the switch statemnt.  However, in
nodemgr_process_unit_directory(), infop is incremented on every loop,
instead of only those that hit the default: case.  As such, if the
switch statement ever matches a non-default case, infop will be
incremented and by the time the end of the config rom is reached,
quadlets may have been written past the end of the allocated array.

By simply moving the increment of infop into the default case, the
problem is fixed.  In my testing (albeit, with kernel 2.4.18), this
small change had no negative effects and actually made available some
new config rom data in the quadlets array of the unit directory
structure that were previously "lost".  Here is a diff against the
latest version in CVS when I checked (version 874).

Thanks,
-Scott

--- -	Thu Apr 17 17:21:08 2003
+++ nodemgr.c	Thu Apr 17 17:17:12 2003
@@ -917,7 +917,7 @@
 	address += 4;
 
 	infop = (quadlet_t *) ud->quadlets;
-	for (; length > 0; length--, address += 4, infop++) {
+	for (; length > 0; length--, address += 4) {
 		int code;
 		quadlet_t value;
 		quadlet_t *quadp;
@@ -990,7 +990,7 @@
 			   CSR offsets for now.  */
 			code &= CONFIG_ROM_KEY_TYPE_MASK;
 			if ((code & 0x80) == 0)
-				*infop = quad;
+				*infop++ = quad;
 			break;
 		}
 	}






