From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: first shot at unified libraw1394
Date: Tue, 29 Apr 2008 21:20:02 -0400
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<200804290056.03952.jwilson@redhat.com>
In-Reply-To: <200804290056.03952.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200804292120.02173.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

On Tuesday 29 April 2008 12:56:03 am Jarod Wilson wrote:
> On Thursday 24 April 2008 02:56:39 am Dan Dennedy wrote:
> > I have worked on unifying libraw1394 across legacy ieee1394 and the
> > new firewire (juju). It is mostly working in preliminary tests with
> > testlibraw, dvcont, dvgrab, libiec61883's test-dv, and Kino. On juju,
> > dvgrab and test-dv crash on exit
>
> See Red Hat bugzilla #444354 and the patch attached to it. We're up against
> a new Fedora release and I'm on the road at the moment, so I haven't yet
> forwarded the patch along, but it does indeed fix the persistent segfault
> on exit from dvgrab that we'd been seeing.
[...]

Also, thanks much for doing this, it was on my "maybe after we get moved to 
the new office" list, but I'm much happier to not have to do it. :)

I do intend to get a build into post-Fedora 9 rawhide using your git tree so 
we can start getting wider testing that way. 

-- 
Jarod Wilson
jwilson@redhat.com



