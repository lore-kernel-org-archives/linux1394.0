From: Dan Dennedy <dan@dennedy.org>
Subject: Re: My initial juJu testing results
Date: Wed, 13 Jun 2007 15:57:41 -0700
References: <200706122233.40989.dan@dennedy.org>
	<200706131428.21994.dan@dennedy.org>
	<467068F5.8060007@s5r6.in-berlin.de>
In-Reply-To: <467068F5.8060007@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200706131557.41631.dan@dennedy.org>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wednesday 13 June 2007 3:00:21 pm Stefan Richter wrote:
> Dan Dennedy wrote:
> > On Tuesday 12 June 2007 11:47:24 pm Stefan Richter wrote:
> >> Dan Dennedy wrote:
> >>> I am using the juju branch of the linux1394-2.6 git repo (2.6.21-rc3)
> >>
> >> I didn't update the Juju branch anymore since it was pulled by Linus
> >
> > The libraw1394 juju branch does not work with the master branch (API
> > incompatibile) of the linux1394-2.6 repo.
>
> There were some last-minute ABI changes, yes...  I didn't realize they
> were incompatible on x86.  Or is it just that headers aren't found due
> to file renames?  I haven't used the userspace ABI myself yet, sorry.

API, not just ABI--mismatching struct fields mostly related to iso stuff, e.g. 
struct fw_cdev_iso_packet.

> It is supposed to remain stable from 2.6.22 on though, API/ABI-wise.
>
> >> before 2.6.21-rc1.
>
> (I actually meant "before 2.6.22-rc1", after 2.6.21.)
>
> >> So there are already some updates in Linus' tree
> >> which are not in the branch.
> >> http://marc.info/?l=linux1394-devel&m=118030235629835
> >
> > Is the for-linus compatible with libraw1394-juju?
>
> What's right now in the for-linus branch is identical with what is in
> Linus' latest -rc.  The master branch is only a few patches ahead of
> this, none of them affect the character device interface.  IOW if master
> is incompatible, then for-linus is so too.

I just checked through the gitweb, and for file include/linux/firewire-cdev.h,
juju-historic and for-linus are correct for said struct, and what is in master 
is the old struct.

Oh, now I see:
http://git.kernel.org/?p=linux/kernel/git/ieee1394/linux1394-2.6.git;a=commit;h=1ca31ae7cfed3e2a8e48fbf6ed6cac06495b6158

but it appears libraw1394-git was just updated minutes ago :-)

That might explain some of my problems. I will switch to master and update 
libraw and retest.



