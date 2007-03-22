Message-ID: <4602E19E.1000303@s5r6.in-berlin.de>
Date: Thu, 22 Mar 2007 21:05:50 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Patches and contributing.
References: <1174513718.5519.7.camel@wombat>	
	<59ad55d30703220706p34896537ye2c38aeb69a3a4b5@mail.gmail.com>	
	<4602B99F.3080702@s5r6.in-berlin.de>
	<1174588412.6121.8.camel@wombat>
In-Reply-To: <1174588412.6121.8.camel@wombat>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: marc@vidiom.com
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

Marc Butler wrote in p-mail:
> If you have hints on tracking your git repositories and building
> testable kernels it would be much appreciated.

If you pull from kernel.org's linux1394-2.6.git, then you could take the
juju branch or the master branch. The former is based on 2.6.21-rc3, so
you need a local git repo containing something at least as new as
2.6.21-rc3. If possible, I will update the juju branch in a linear
fashion, i.e. I will avoid to 'reset' or 'rebase' it. If a kernel API
change will make it necessary, I will pull from Linus to the juju branch.

The master branch OTOH is frequently rebased; usually when Linux
released an -rc1, sometimes also in between. This is because this branch
is primarily meant as an outlet to Andrew Morton who generates the
ieee1394.git patch for -mm from that branch. IOW the history of that
branch is sometimes rewritten. (There is also the for-linus branch which
is entirely useles for anybody else than Linus. I rebuild that branch
from scratch each time before I send a pull request to Linus.)

With the proper switches to git or in .git/remotes/... it is possible to
repeatedly pull also from repos which are sometimes rebuilt or rebased
or reset. However, if somebody would like me to set up branches (besides
the juju branch) which are only linearly updated or/and are based on a
kernel version other than recent -rc versions, please say so and I will
see what I can do.

There are also my quilt-generated and quilt-manageable patchkits for a
few different base kernels available here:
http://me.in-berlin.de/~s5r6/linux1394/updates/
As you can see, I recently even added a distro-specific patchkit on
request. These kits are quite simple for me to generate, except that
  - all but one version are only compile-tested, not runtime-tested,
  - from time to time I discontinue a patchkit to limit the number of
    maintained patchkits,
  - some of the newest features of the Juju stack are not being back-
    ported to kernels earlier than 2.6.21-rcX. In fact I consider to
    discontinue the Juju part of my patchkits in the 2.6.{18,19,20}
    backports sooner than later.

People who want to contribute to Juju's development should of course try
to stay very current, since Kristian is usually proceeding quite quickly.

People who want to submit patches for the mainline drivers can base
their patches on a reasonably recent Linux release. Merging such patches
into the most current ieee1394 sources is part of my "job".

As far as building kernels with FireWire driver updates goes, I hesitate
to give instructions. As mentioned, using Linus' latest -rc is at the
moment the most reasonable approach in order to work with Juju. Maybe
once 2.6.21 is out, this can be used as a base for a longer period.

The sources from linux1394-2.6.git should not be used directly to build
a kernel. It's better to pull from linux1394-2.6.git into a local
branch, then merge that branch into a local (master) branch based on a
known state. As I said, linux1394-2.6.git has so far not been set up
with this usage in mind but I can try to make it more suitable for such
usage if people tell me what they need.
-- 
Stefan Richter
-=====-=-=== --== =-==-
http://arcgraph.de/sr/



