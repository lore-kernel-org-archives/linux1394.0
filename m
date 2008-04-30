Message-ID: <27dd34e60804292039o63362ben396063174bc253cf@mail.gmail.com>
Date: Tue, 29 Apr 2008 20:39:38 -0700
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: first shot at unified libraw1394
In-Reply-To: <200804292120.02173.jwilson@redhat.com>
MIME-Version: 1.0
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<200804290056.03952.jwilson@redhat.com>
	<200804292120.02173.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Apr 29, 2008 at 6:20 PM, Jarod Wilson <jwilson@redhat.com> wrote:
> On Tuesday 29 April 2008 12:56:03 am Jarod Wilson wrote:
>  > On Thursday 24 April 2008 02:56:39 am Dan Dennedy wrote:
>  > > I have worked on unifying libraw1394 across legacy ieee1394 and the
>  > > new firewire (juju). It is mostly working in preliminary tests with
>  > > testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino. On juju,
>  > > dvgrab and test-dv crash on exit
>  >
>  > See Red Hat bugzilla #444354 and the patch attached to it. We're up against
>  > a new Fedora release and I'm on the road at the moment, so I haven't yet
>  > forwarded the patch along, but it does indeed fix the persistent segfault
>  > on exit from dvgrab that we'd been seeing.
>  [...]
>
>  Also, thanks much for doing this, it was on my "maybe after we get moved to
>  the new office" list, but I'm much happier to not have to do it. :)
>
>  I do intend to get a build into post-Fedora 9 rawhide using your git tree so
>  we can start getting wider testing that way.

OK, well, in that case, I am going to do a quick test of that patch,
relocate the juju files, update the docs, and commit it to svn. Oh, I
noticed on my Ubuntu box that since I removed the deprecated iso
functions from this new version that it broke the version of libdc1394
from the package (and therefore ffmpeg and gstreamer-ffmpeg packages).
I was wondering what would happen if I kept the same soversion, and
now I see. While no function signatures and public types changed, I
did remove some things. Well, it looks like I will have to increment
the libtool major version and require binaries to rebuild. I dunno if
their libdc1394 is oldish and legacy iso has already been removed from
libdc1394, but if not we are looking at needing a patch to libdc1394
to remove support for that form of iso support.

-- 
+-DRD-+



