From: Manish Singh <manish.singh@oracle.com>
Subject: Re: Trivial patch: libraw1394
Message-ID: <20030717022745.GA22813@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
References: <20030717021207.GB22718@ca-server1.us.oracle.com>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="k1lZvvs/B4yU6o8G"
Content-Disposition: inline
In-Reply-To: <20030717021207.GB22718@ca-server1.us.oracle.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 19:28:34 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--k1lZvvs/B4yU6o8G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Jul 16, 2003 at 07:12:07PM -0700, Manish Singh wrote:
> The following patch fixes src/Makefile.am in libraw1394 to actually build
> version.c. There was trailing whitespace after the \ which confuses automake.
> 
> It's unfortunate this happened; the tests in libraw1394.m4 fail since
> raw1394_get_libversion() isn't defined when version.c isn't built.
> 
> Ben, do you not use make dist and distcheck when doing releases? That catches
> these sorts of things.

And uhm, actually attach the patch here.

-Manish

--k1lZvvs/B4yU6o8G
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="libraw1394-makefile-bogus-whitespace.patch"

Index: src/Makefile.am
===================================================================
--- src/Makefile.am	(revision 124)
+++ src/Makefile.am	(working copy)
@@ -12,7 +12,7 @@
 	readwrite.c       \
 	iso.c             \
 	fcp.c             \
-	arm.c             \	      
+	arm.c             \
 	version.c         \
 	kernel-raw1394.h  \
 	raw1394_private.h

--k1lZvvs/B4yU6o8G--



