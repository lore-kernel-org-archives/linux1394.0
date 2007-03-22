Message-ID: <4602B490.10505@s5r6.in-berlin.de>
Date: Thu, 22 Mar 2007 17:53:36 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Patch: fw-device.h juju stack.
References: <1174422215.7147.7.camel@wombat>
In-Reply-To: <1174422215.7147.7.camel@wombat>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: marcbutler@fastmail.com.au
Cc: linux1394-devel@lists.sourceforge.net

Marc Butler wrote:
> Adds constants for phy registers. (FIXME: fw-card.c:398)
> I have tried to be careful: but it is of course prudent to double-check
> the constants.
> 
> I thought fw-device.h looked like the most appropriate home.

Marc, a few remarks to the formalities for patches for the Linux kernel.
Juju isn't part of Linus' kernel (yet), but it is already part of Andrew
Morton's -mm patchset, so these rules apply.

  - A patch for the Linux kernel has to be signed off by submitters.
The sign-off has a specific meaning, see
http://lxr.linux.no/source/Documentation/SubmittingPatches#L282 .
Usually the author signs off (and whoever reviews and forwards the
patch).  In very simple cases in terms of the origin of a patch, like
this addition of a few constants obtained from open specifications, it
is sufficient if a maintainer signs off.

  - The e-mail subject is the first line and title of the the commentary
on a patch. Except for a [__] prefix it will go into the git source
repositories of the Linux kernel project and into changelogs.  The
e-mail body up until and excluding a line containing only '---' or
certain other delimiters will be the rest of the commentary as later
seen in the repositories and in detailed changelogs.

This text should be brief but of the necessary precision. It is about
/what/ a patch does and maybe /why/.  Only in very complicated cases it
is also about /how/ the patch does what it does.

The description should _not_ include information on how the patch should
be handled (e.g. to which Linux version or development tree it applies
or what has to be done before the patch is applicable...).  Such other
information can be prepended to the subject, enclosed in brackets, e.g.
[PATCH 2.6.20] title of patch
[RFC PATCH scsi-misc 05/12] title of patch
or it can be written out in the e-mail body after the '---' line.

  - The patch title, i.e. subject, should indicate the subsystem which a
patch modifies. However, everything which is forwarded by me via
linux1394-2.6.git gets a "ieee1394: " prefix (old stack) or "firewire: "
prefix (new stack) tacked on by me anyway, regardless if people like it
or not. :-)

  - The information which files a patch modifies is often not necessary
in the title and description of a patch.  Bigger patches or patches
which touch some rather important or unexpected files should be posted
with a diffstat after the '---' line.


So, there are quite a few formalities to observe if a kernel patch is
meant to go upstream. But in the end these rules make life easier for
both submitters and maintainers.

Of course these rules do not apply if a patch was posted merely as a
basis of discussion or for being tested outside of the mainline sources.
Also, like I mentioned WRT signing a patch off, I can very well bring a
patch into the required format myself when I commit it, as long as the
necessary changes are non-essential and don't become too much work.

Therefore I hope this reply doesn't put you off. :-)
-- 
Stefan Richter
-=====-=-=== --== =-==-
http://arcgraph.de/sr/



