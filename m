Message-ID: <49B6DBE9.9000001@s5r6.in-berlin.de>
Date: Tue, 10 Mar 2009 22:30:17 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: drivers/firewire on linux-2.6
References: <1231571060.3538.18.camel@localhost.localdomain><49686465.70501@s5r6.in-berlin.de><20090110011557.9d94e111.akpm@linux-foundation.org><496872E0.9030007@s5r6.in-berlin.de><1231773620.6365.21.camel@gaara.bos.redhat.com><496B9FC7.3090108@colorfullife.com>	<1231792712.6365.31.camel@gaara.bos.redhat.com>	<006101c99bc5$c99ad580$9c03b988@ampex.com>	<49ACDBBE.5010802@s5r6.in-berlin.de>
	<000f01c9a0f0$7a7d7f90$9c03b988@ampex.com>
In-Reply-To: <000f01c9a0f0$7a7d7f90$9c03b988@ampex.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Li-Juen Hwang <lwen@ampex.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Li-Juen Hwang wrote:
>     looks like worth trying the new stack or compiling
>     both and try.
>     But my kernel is 2.6.28. What's the most current release?
>     is it 2.6.29 or 2.6.30?

http://www.kernel.org/ lists the latest kernels.  2.6.29 is not yet
finished; it will perhaps be released in two weeks or one week or so.

>     Is there any patch for firewire and ieee1394 stack on 2.6.28?

Yes.  One thing which is missing at http://ieee1394.wiki.kernel.org/ is
a page about the 1394 driver development repository.  An older page at
http://www.linux1394.org/svn.php mentions that there is a git repository.

For gitweb browsing:
http://www.kernel.org/git/?p=linux/kernel/git/ieee1394/linux1394-2.6.git

For git pull:
git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394-2.6.git

There are several branches in it.  The most important ones are master
and for-next; they are identical at the moment.

master is a merge branch with all the current updates; for-next is a
merge branch with all updates which will probably be pulled into the
mainline when Linus opens his next "merge window".  (The next one would
be the time between 2.6.29 and 2.6.30-rc1.  In about a week or so I will
post a summary of firewire changes which are pending for inclusion into
2.6.30-rc1.)  Stephen Rothwell automatically pulls linux1394-2.6.git's
for-next branch into his almost daily updated linux-next.git repository
for integration testing together with a multitude of other kernel
development repositories.

So far, linux394-2.6.git's primary purpose has been to give something
easy for Andrew Morton (now indirect via Stephen Rothwell) and for Linus
Torvalds to pull.  As far as I know, Linux FireWire developers only
rarely clone or pull linux394-2.6.git.  It is probably not very
comfortable to work with linux394-2.6.git because its branches are based
on (or contain) usually very recent development snapshots of Linus'
linux-2.6.git tree.

Besides linux-2.6.git at kernel.org, there is also a makeshift patch
tracker at http://user.in-berlin.de/~s5r6/linux1394/ ('pending',
'submitted', 'merged' directories), and patch kits and quilt series at
http://user.in-berlin.de/~s5r6/linux1394/updates/.

These patch kits (i.e. combined patches) and quilt series are always
similar to what is present at linux1394-2.6.git's master branch.
Sometimes they are slightly behind, sometimes slightly ahead.  As you
can see, I upload these patch kits for a few different kernel releases.
They all correspond to kernel.org releases only; they may not apply to
respective distributor kernel sources if the distributor carries
conflicting patches.

I have been thinking of providing equivalents of these quilt series in a
git repository (or as branches in linux1394-2.6.git) but haven't yet
started doing so.

>     Or can i replace them with code on most current release?
>     i mean replacing firewire&ieee1394 stack of 2.6.28 with the stacks
>     of most current release, would it work? 

This might work, but sometimes it doesn't.  The main kernel always has
some small internal changes here and there which make kernel releases
somewhat source-incompatible to each other.

Right now I think it should be possible to use drivers/firewire/ from
kernel 2.6.29-rc7 in 2.6.28(.y) without problem.  Ditto
drivers/ieee1394/, perhaps with the exception of eth1394.  But I
wouldn't recommend it.
-- 
Stefan Richter
-=====-==--= --== -=-=-
http://arcgraph.de/sr/



