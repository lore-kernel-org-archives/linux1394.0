Message-ID: <4730E685.4010208@s5r6.in-berlin.de>
Date: Tue, 06 Nov 2007 23:11:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] add parameter to quiet error on device removal
References: <20071106210818.GB30452@redhat.com>
In-Reply-To: <20071106210818.GB30452@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> This patch adds a suppress_logout_warning parameter, which can be used
> to prevent fw-sbp2 from logging an error when a logout command fails
> (usually because the device was just powered off).

We could actually suppress this error always if it was an
SBP2_LOGOUT_REQUEST.  I see no need to add a module parameter for this.

Furthermore, at least on my test systems I already get the message
before the one you are deactivating, i.e. "orb reply timed out,
rcode=0x11".  Could it be that you tested with a disk which has a "soft
power-off" function?

...
> --- fw-sbp2.c.orig	2007-11-06 16:01:20.000000000 -0500
> +++ fw-sbp2.c	2007-11-06 16:05:28.000000000 -0500
> @@ -102,6 +102,13 @@

Nitpick:  It's customary to create the diff with paths like
a/drivers/firewire/fw-sbp2.c.  This way the patch can be applied from
the root directory of the kernel source tree with the -p1 option, like
it's usual for kernel patches.  Of course this doesn't matter if only
files in a single subdirectory are patched and this directory is known.
(Except that I have to add the paths manually when I "quilt import" or
"git am" a patch.)

Also, it's always nice to generate the patch with diff's option -p.
This makes patches easier to review.
-- 
Stefan Richter
-=====-=-=== =-== ---=-
http://arcgraph.de/sr/



