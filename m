From: Jim Radford <radford@blackbean.org>
Subject: [PATCH] 1/2 request_module support
Message-ID: <20040110191503.GA32337@blackbean.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 10 11:16:01 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The linux1394 core subverts normal module loading semantics for
raw1394, video1394, etc. by registering chardev for all of these
potential sub devices without re-providing the standard module loading
semantics.  This patch attempts to fix this.  It was tested and
written for 2.4, but this patch is with respect to the trunk (2.6).
It applies with -F100 to the 2.4 branch.  With 2.4 you can add the
following to your modules.conf.

 alias char-major-171-0  raw1394
 alias char-major-171-16 video1394
 alias char-major-171-32 dv1394
 alias char-major-171-48 amdtp

In 2.6 this can be done automatically.  See my next post.

Alternatively we could explicitly load the correct driver when you
open a device in any of the minor sub ranges.  Thoughts?

-Jim



