Date: Sat, 18 Oct 2008 01:19:21 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [patch] static analysis of libraw1394
In-Reply-To: <20080930210532.GA13543@hovland.org>
Message-ID: <tkrat.fe562ecde85dee55@s5r6.in-berlin.de>
References: <20080930210532.GA13543@hovland.org>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, Erik Hovland <erik@hovland.org>

On 30 Sep, Erik Hovland wrote:
> I ran libraw1394 from the git repo through prevent. It turned up a few
> issues.
> 
> The patches to highlight (and fix) these issues are attached to
> this email as a bz2ip compress tarball. Let me know if you
> want them in another format or more explanation.

Looks good to me overall, thanks.  I will reply with all of your seven
patches in plaintext.  That way, Dan can simply file the patches he
likes into an mbox and run "git am" on the mbox.  And people can review
and comment on the patches directly in their MUA.

And while I am at it, I will also send two trivial patches of my own and
a crash fix.  (Bug report and initial version of the fix came from
Adrian Knoth via IRC.)  Coming up:

Erik Hovland (7):
      Makes extra sure strings are not overrun.
      Makes sure to check any return values
      Makes sure a value is returned by the function.
      Make sure that we have the right types.
      Compare unsigned values instead of subtracting them.
      Protect against resource leaks.
      Make sure variables are initialized before used.

Stefan Richter (3):
      Address some compiler warnings
      Reduce nesting depth in new_handle dispatchers
      Fix segfault in juju's handle_arm_request

 src/arm.c          |    2 -
 src/dispatch.c     |   85 ++++++++++++++++++++++++--------------------
 src/eventloop.c    |    2 +-
 src/fw-iso.c       |   14 ++++---
 src/fw.c           |   51 ++++++++++++++++----------
 src/main.c         |    2 -
 tools/testlibraw.c |    3 +-
 7 files changed, 88 insertions(+), 71 deletions(-)

-- 
Stefan Richter
-=====-==--- =-=- =--=-
http://arcgraph.de/sr/




