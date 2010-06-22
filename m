Date: Wed, 23 Jun 2010 01:52:39 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 0/8] firewire: cdev ABI updates
In-Reply-To: <tkrat.00116e4425f35b7c@s5r6.in-berlin.de>
Message-ID: <tkrat.4ef67e944237330b@s5r6.in-berlin.de>
References: <tkrat.ba0692c55cd50593@s5r6.in-berlin.de>
	<tkrat.00116e4425f35b7c@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On 20 Jun, Stefan Richter wrote:
> The patches have been committed to a temporary branch called "testing"
> at the firewire drivers development repository:
> 
>     git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git testing
> 
>     gitweb:
>     http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=shortlog;h=refs/heads/testing
> 
> This branch may be rebuild or deleted in case of negative feedback about
> the proposed patches.
> 
> The patches are also available as quilt series and combo patches in my
> backports to a few stable kernel series at
> 
>     http://user.in-berlin.de/~s5r6/linux1394/updates/
> 
> The corresponding libraw1394 patches are available at the libraw1394
> mirror repository, also in a "testing" branch:
> 
>     git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing
> 
>     gitweb:
>     http://git.kernel.org/?p=libs/ieee1394/libraw1394.git;a=shortlog;h=refs/heads/testing


PS,

a little how-to if somebody wants to test the sources from git.  First
about libraw1394 because that's easier than the kernel, and very quick
to clone/ pull/ checkout/ build.

https://ieee1394.wiki.kernel.org/index.php/Juju_Migration#libraw1394
shows the commands needed to clone Dan's main repository and build from
its master branch.

The testing branch at kernel.org is currently a direct successor of
Dan's master.  You can create a local copy of the testing branch for
example this way:

$ cd libraw1394/    # the directory from the initial clone
$ git branch        # should be Dan's "master" head
* master
$ git describe
v2.0.5-5-gf806f3d
$ git checkout -b testing   # create new "testing" head and check it out
Switched to a new branch 'testing'
$ git branch
  master
* testing
$ git describe
v2.0.5-5-gf806f3d
$ git pull git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git testing
>>>From git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394
 * branch            testing    -> FETCH_HEAD
Updating f806f3d..e5b805d
Fast-forward
 src/dispatch.c     |   13 +---
 src/fw-iso.c       |   42 ++++++++-----
 src/fw.c           |  169 +++++++++++++++++++++++++++++++++++-----------------
 src/fw.h           |    2 +
 src/iso.c          |   10 ++--
 tools/dumpiso.c    |   22 ++++---
 tools/testlibraw.c |    4 +-
 7 files changed, 165 insertions(+), 97 deletions(-)
$ git describe
v2.0.5-17-ge5b805d
$ gitk &   # possibly the one git command that I use most :-)

Now build, install, enjoy.

If you aren't convinced, switch back to master:
$ git checkout master
Switched to branch 'master'

But if you are, you could track the testing branch for future updates:
$ git remote add k-org git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394.git
$ git fetch k-org
>>>From git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394
 * [new branch]      fixes      -> k-org/fixes
 * [new branch]      master     -> k-org/master
 * [new branch]      testing    -> k-org/testing
$ git checkout testing
Switched to branch 'testing'
$ git branch --set-upstream testing k-org/testing
Branch testing set up to track remote branch testing from k-org.
$ git pull --verbose
>>>From git://git.kernel.org/pub/scm/libs/ieee1394/libraw1394
 = [up to date]      fixes      -> k-org/fixes
 = [up to date]      master     -> k-org/master
 = [up to date]      testing    -> k-org/testing
Already up-to-date.

Now that the local "testing" branch was set up to track the remote
"k-org/testing" branch, you can simply say "git checkout testing; git
pull"  to fetch and merge new stuff from kernel.org's
libraw1394.git:testing --- as well as "git checkout master; git pull" to
see what's at dennedy.org's libraw1394.git:master.

One more word on building libraw1394:  Remember to replace
/usr/include/linux/firewire-cdev.h by a brand new one with the proposed
ABI extensions.  Or configure the libraw1394 build to pick up headers
from somewhere else:
$ ./configure --with-fw-dir=/home/stefan/SRC/linux-2.6.36-rc1/include/
and rebuild.

OK, it will be a while until 2.6.36-rc is out, so maybe some more git
clones and pulls are in order.

$ cd ..
$ git clone git://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux-2.6.git

This will take a whole while.  You end up with a linux-2.6/ whose master
branch currently points at v2.6.35-rc3.  That might not work too well,
and you are going to want to have a new branch for firewire experiments
anyway:
$ git checkout -b mine v2.6.34
Checking out files: 100% (8392/8392), done.
Switched to a new branch 'mine'

Configure and make the vanilla kernel to see whether it works at all.

Now fetch some driver updates:
$ git remote add -t master -t testing -f linux1394 git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git
Updating linux1394
>>>From git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6
 * [new branch]      master     -> linux1394/master
 * [new branch]      testing    -> linux1394/testing

And pull these into "mine":
$ git pull . remotes/linux1394/testing
>>>From .
 * remote branch     linux1394/testing -> FETCH_HEAD
warning: too many files (created: 1038 deleted: 352), skipping inexact rename detection
Auto-merging Documentation/feature-removal-schedule.txt
CONFLICT (content): Merge conflict in Documentation/feature-removal-schedule.txt
Auto-merging drivers/firewire/core-cdev.c
Auto-merging drivers/firewire/net.c
Auto-merging drivers/firewire/ohci.c
Auto-merging drivers/firewire/sbp2.c
Auto-merging drivers/ieee1394/sbp2.c
Auto-merging drivers/media/dvb/firewire/firedtv-fw.c
Auto-merging include/linux/firewire-cdev.h
Automatic merge failed; fix conflicts and then commit the result.
# Simply ignore the Documentation/feature-removal-schedule.txt mess.
$ git commit -a -m "Merge linux1394/testing."
[mine 1aaeb1c] Merge linux1394/testing.
$ gitk &   # See the result.

Rebuild + reinstall + reload the modules (if the firewire drivers were
configured as loadable modules) or the kernel (if you linked firewire
drivers statically into the kernel).

There are of course other ways to do it.  I for one still use quilt
instead of git to manage the kernel sources from which I build kernels
that I run.
-- 
Stefan Richter
-=====-==-=- -==- =-===
http://arcgraph.de/sr/





