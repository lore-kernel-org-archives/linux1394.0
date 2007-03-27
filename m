Message-ID: <59ad55d30703271139u3d442790l3c99ffc7b6ba07c6@mail.gmail.com>
Date: Tue, 27 Mar 2007 14:39:44 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: raw1394 on juju
In-Reply-To: <46094186.4010306@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <m3vehc6b2b.fsf@dinky.bitplanet.net>
	<45F11BD7.5010406@jenoptik.com>
	<59ad55d30703090946g135ec790td9316faf2c4b1fc9@mail.gmail.com>
	<46092476.3020305@jenoptik.com> <46094186.4010306@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 3/27/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> Christian Steineck wrote:
> > i have got a test system now for trying your libraw1394 compatibility
> > layer. First here are the system specifications:
> > - Linux Kernel 2.6.20.1 with 1394 patchset from
> > http://me.in-berlin.de/~s5r6/linux1394/updates/2.6.20.y/
> > - libraw 1.2.1 with patch which was attached to the list by you (had to
> > comment out "create.tags=FW_CDEV_ISO_CONTEXT_MATCH_ALL_TAGS" in function
> > " raw1394_iso_recv_init" to compile it against the current juju headers)
>
> Perhaps one thing to note would be the version number of the patchkit,
> so that I could give Kristian an idea what kind of software you run
> there. :-)  Or better yet, do a "bzcat your_copy_of_the_patch.bz2 | grep
> 'firewire:' | head".  If you used the quilt variant, then it's "grep
> 'firewire:' patches/series | tail".
>
> I hope Kristian and I can find some kind of release management for
> kernel patches /and/ library patches (or library tarballs).  And maybe I
> really should stop to provide backports.  At least for dedicated test
> boxes, current 2.6.21-rc is already OK.

I did a git svn init on the libraw1394 svn repo and then git svn
fetch, which without a hitch gave me this repo:

  git://people.freedesktop.org/~krh/libraw1394.git

with gitweb here:

  http://gitweb.freedesktop.org/?p=users/krh/libraw1394.git;a=summary

and I added the juju work I did so far on the juju branch there.  I
copied over the channel and bandwidth functions from existing
libraw1394 code and fleshed out the rawiso implementation a bit more,
but it's still not finished.  Whether or not we want to move
libraw1394 to git permanently is not something I want to push, but
personally I do prefer git over svn by a large margin.

Anyway, I'll be pushing my libraw1394-juju patches into this repo as
it progresses, and try to keep this list up-to-date on the state of
the work.  What's left at this point is testing and debugging the ARM
functions and finishing the rawiso emulation.

Kristian



