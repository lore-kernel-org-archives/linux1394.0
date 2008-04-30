From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: first shot at unified libraw1394
Date: Wed, 30 Apr 2008 10:19:03 -0400
References: <27dd34e60804232356v34f6f708g93b3a959b43be245@mail.gmail.com>
	<200804290056.03952.jwilson@redhat.com>
	<27dd34e60804300034n47f2001ch2d156437c4c99adf@mail.gmail.com>
In-Reply-To: <27dd34e60804300034n47f2001ch2d156437c4c99adf@mail.gmail.com>
MIME-Version: 1.0
Message-Id: <200804301019.03639.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

On Wednesday 30 April 2008 03:34:54 am Dan Dennedy wrote:
> On Mon, Apr 28, 2008 at 9:56 PM, Jarod Wilson <jwilson@redhat.com> wrote:
> >  See Red Hat bugzilla #444354 and the patch attached to it. We're up
> > against a new Fedora release and I'm on the road at the moment, so I
> > haven't yet forwarded the patch along, but it does indeed fix the
> > persistent segfault on exit from dvgrab that we'd been seeing.
>
> I also confirm dvgrab no longer segfaults with the patch, and I
> applied it to my git tree.
> Also, with a minor change I made in Kino tonight, exporting DV over
> firewire works there as well now too. Finally, I also committed the
> libraw1394 documentation updates. I might be making an official
> libraw1394 2.0.0 release by the end of the week.

Excellent, sounds good. Timing should work out well to get that into Fedora's 
development tree pretty much right after Fedora 9 is released. May well also 
push it as an update for Fedora 9 (and maybe 8) after we've put it through 
the paces a bit.

-- 
Jarod Wilson
jwilson@redhat.com



