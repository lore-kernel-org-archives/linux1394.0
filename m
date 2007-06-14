Message-ID: <4670EF67.4020502@s5r6.in-berlin.de>
Date: Thu, 14 Jun 2007 09:33:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: handling of linux1394-2.6.git (was Re: My initial juJu testing
	results)
References: <200706122233.40989.dan@dennedy.org>
	<200706131428.21994.dan@dennedy.org>
	<467068F5.8060007@s5r6.in-berlin.de>
	<200706131557.41631.dan@dennedy.org>
In-Reply-To: <200706131557.41631.dan@dennedy.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:
> API, not just ABI--mismatching struct fields mostly related to iso stuff, e.g. 
> struct fw_cdev_iso_packet.

Well, sometimes different types result in same binary representation.
:-)  Of course that would only be relevant to a prebuilt library.  Since
the juju extension to libraw1394 uses the actual kernel headers rather
than copies of them, of course the types need to match when libraw1394
is compiled.

[...]
>> What's right now in the for-linus branch is identical with what is in
>> Linus' latest -rc.  The master branch is only a few patches ahead of
>> this, none of them affect the character device interface.  IOW if master
>> is incompatible, then for-linus is so too.
> 
> I just checked through the gitweb, and for file include/linux/firewire-cdev.h,
> juju-historic and for-linus are correct for said struct, and what is in master 
> is the old struct.

There are three things that may go wrong (but shouldn't):

1) I access master.kernel.org which automatically syncs with
git.kernel.org.  In the past, there were huge lags due to performance
issues on their servers.  Now that gitweb is running on a dedicated
machine, these lags are gone.  AFAICS gitweb reflects what I pushed to
master.kernel.org a few days ago.

2) Gitweb often shows you old stuff, or at least Seamonkey is showing me
old stuff in gitweb.  (Seamonkey and other Mozilla-based browsers seem
to do more caching than some other browsers.)  If the HEAD = master
doesn't point to 03369368e5a8d59f443d3b6e38b8bdd424e625ba or for-linus
doesn't point to ca9a7af35f1ce4a990c6c3aace65ed36f89d50bf right now,
press reload.  Even if you see an up-to-date view and switch to a
different view (e.g. different branch), that other view may be outdated
again and you need to reload that view too.

3) Gitweb had bugs in the past WRT display of branches other than HEAD.
In particular, shortlogs were plain wrong, but that seems to be fixed
now.  These bugs remained longer on kernel.org's installation than in
upstream gitweb because they had gitweb patched for performance and
hadn't the resources to merge upstream gitweb fixes.

Anyway.  Right now, the layout of linux1394-2.6.git is:

    juju-historic branches off of Linus' v2.6.21-rc3, and has not been
    updated since Linus pulled it between 2.6.21 and 2.6.22-rc1.

    origin points to something from Linus' tree on May 31, a number of
    commits past v2.6.22-rc3.

    for-linus branches off origin and contains 7 commits after that.
    This stuff is from May 31 and before and is already in Linus' tree.

    master branches off of for-linus and contains 15 commits after that,
    the last one from June 10.

Note, this layout may change anytime.  I delete and rebuild the
for-linus branch each time before I send a pull request to Linus.  I
sometimes delete and rebuild master at the same time, or I do so
sometime after Linus pulled.  for-linus is the outlet to Linus, nothing
more.  And importantly, master is the outlet to Andrew Morton who
regularly creates a git-linux1394.patch from linux1394-2.6.git (pulled
from scratch, not pulled incrementally) as diff against Linus' tree.
The origin branch always points to something from Linus' tree and is
always an indirect or direct base of master and for-linus.

Therefore,
  - the for-linus branch is uninteresting to anybody except Linus,
    except if you want to have a look at what was in the last pull
    request.
  - master cannot be pulled incrementally because it is rebuilt from
    time to time.  This happened unusually often after 2.6.21 because
    of the Juju merge process.  To pull it, use an entirely new branch
    in your local repo or use certain options (I don't know which).
  - Probably nobody should use master directly but rather the delta
    from Linus' latest git to master, or from Linus' latest -rc to
    master.

Until recently, the quilt trees at
http://me.in-berlin.de/~s5r6/linux1394/updates/ were better suited for
people to try out ieee1394 updates because it's immediately obvious on
which kernel they go on top and a selection of different kernels is
available.  However I didn't update them for some time now due to other
business.  And maybe I should publish them additionally as git tree for
git users.
-- 
Stefan Richter
-=====-=-=== -==- -===-
http://arcgraph.de/sr/



