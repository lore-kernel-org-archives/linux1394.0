From: Manish Singh <manish.singh@oracle.com>
Subject: Trivial patch: libraw1394
Message-ID: <20030717021207.GB22718@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 19:13:05 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The following patch fixes src/Makefile.am in libraw1394 to actually build
version.c. There was trailing whitespace after the \ which confuses automake.

It's unfortunate this happened; the tests in libraw1394.m4 fail since
raw1394_get_libversion() isn't defined when version.c isn't built.

Ben, do you not use make dist and distcheck when doing releases? That catches
these sorts of things.

-Manish



