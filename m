From: Jody McIntyre <scjody@modernduck.com>
Subject: 'signed char tcode' vs 'unsigned char tcode'
Message-ID: <20050922224908.GC1114@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep 22 15:50:44 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, Dan Dennedy <dan@dennedy.org>

On July 7, Dan Dennedy committed a fix to SVN making tcode an unsigned
char.  See r1295.

Also on July 7, Linus committed a fix to his tree making tcode a signed
char.  See
http://marc.theaimsgroup.com/?l=git-commits-head&m=112070205320367&w=2

Does anyone have any strong feelings as to which is "correct"?  It
doesn't make any difference to the operation of the code.

I'm inclined to go with Dan's version for consistency.

Cheers,
Jody



