From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] pcilynx: add_card: reduce stack usage
Message-ID: <20050202224833.GK21958@conscoop.ottawa.on.ca>
References: <20050202204335.GA19829@phunnypharm.org> <42014C33.3000308@osdl.org>
Mime-Version: 1.0
In-Reply-To: <42014C33.3000308@osdl.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb  2 14:52:24 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Randy.Dunlap" <rddunlap@osdl.org>
Cc: Ben Collins <bcollins@debian.org>, linux1394-devel@lists.sourceforge.net, andreas.bombe@munich.netsurf.de

On Wed, Feb 02, 2005 at 01:54:59PM -0800, Randy.Dunlap wrote:
> 
> Who is actively maintaining linux-1394 now?
> It seems ... uhm... confused.

I don't mind who is the maintainer, as long as they're responsive to
patches and send things upstream regularly.  Until Tuesday, nothing had
been merged upstream in over 6 months.

I did send a patch to MAINTAINERS as part of my push to akpm.  I
discussed this with Dan beforehand but not Ben because I didn't think he
cared about 1394 anymore.  Apparently I was mistaken.  Sorry for the
confusion.

Ben, do you agree with the patch below, given that I have time to deal
with 1394 patches:

diff -Nru a/MAINTAINERS b/MAINTAINERS
--- a/MAINTAINERS	2005-02-01 11:29:25 -05:00
+++ b/MAINTAINERS	2005-02-01 11:29:25 -05:00
@@ -1082,30 +1082,40 @@
 L:	linux-kernel@vger.kernel.org
 S:	Maintained
 
+IEEE 1394 ETHERNET (eth1394)
+L:	linux1394-devel@lists.sourceforge.net
+W:	http://www.linux1394.org/
+S:	Orphan
+
+IEEE 1394 SBP2
+L:	linux1394-devel@lists.sourceforge.net
+W:	http://www.linux1394.org/
+S:	Orphan
+
 IEEE 1394 SUBSYSTEM
-P:	Ben Collins
-M:	bcollins@debian.org
+P:	Jody McIntyre
+M:	scjody@steamballoon.com
 L:	linux1394-devel@lists.sourceforge.net
 W:	http://www.linux1394.org/
 S:	Maintained
 
 IEEE 1394 OHCI DRIVER
-P:	Ben Collins
-M:	bcollins@debian.org
+P:	Jody McIntyre
+M:	scjody@steamballoon.com
 L:	linux1394-devel@lists.sourceforge.net
 W:	http://www.linux1394.org/
 S:	Maintained
 
 IEEE 1394 PCILYNX DRIVER
-P:	Andreas Bombe
-M:	andreas.bombe@munich.netsurf.de
+P:	Jody McIntyre
+M:	scjody@steamballoon.com
 L:	linux1394-devel@lists.sourceforge.net
 W:	http://www.linux1394.org/
 S:	Maintained
 
 IEEE 1394 RAW I/O DRIVER
-P:	Ben Collins
-M:	bcollins@debian.org
+P:	Dan Dennedy
+M:	dan@dennedy.org
 L:	linux1394-devel@lists.sourceforge.net
 W:	http://www.linux1394.org/
 S:	Maintained






> 
> >I'm sure Dan will apply it soon to svn.
> 
> 
> -- 
> ~Randy
> 
> 
> -------------------------------------------------------
> This SF.Net email is sponsored by: IntelliVIEW -- Interactive Reporting
> Tool for open source databases. Create drag-&-drop reports. Save time
> by over 75%! Publish reports on the web. Export to DOC, XLS, RTF, etc.
> Download a FREE copy at http://www.intelliview.com/go/osdn_nl
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



