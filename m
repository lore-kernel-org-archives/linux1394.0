From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: [PATCH] increase login orb reply timeout
Date: Fri, 25 Jan 2008 13:02:30 -0500
References: <47916B89.2060900@redhat.com> <479764E3.5090108@redhat.com>
	<479A1CBC.8000500@s5r6.in-berlin.de>
In-Reply-To: <479A1CBC.8000500@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200801251302.30924.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Kristian =?iso-8859-1?q?H=F8gsberg?= <krh@bitplanet.net>, linux1394-devel@lists.sourceforge.net

On Friday 25 January 2008 12:30:36 pm Stefan Richter wrote:
> Jarod Wilson wrote:
> > Stefan Richter wrote:
> >> But let's use the fixed timeout for now.  We can revisit this once we
> >> adressed the other issues with fw-sbp2's scheduling of login/ inquiry/
> >> reconnect/ logout work.  Solutions to those issues might also allow us
> >> to use huge timeouts, even for other management ORBs.
> >
> > Hrm. I think I'm ready to revisit this now. :)
> >
> > It seems I actually *do* exceed 20s on occasion with drives hooked to my
> > laptop's firewire controller, once I get past the 'giving up on config
> > rom' issue. Seems to me this is just a really crappy, slow controller,
> > but does seem to behave reliably when config rom reads are successful and
> > I obey the full orb timeout specified in the config rom.
>
> Just to avoid confusion:  Just now I reordered the patch queue at
> linux1394-2.6.git while rebasing it to v2.6.24.  If you have a patch
> which makes use of Unit_Characteristics, based on whatever tree you work
> on, just send it and I'll refresh it for upstream.

No worries, it applies cleanly to the rebased linux1394 tree as well. I'm 
going to send it up in just a sec for comments and review -- not sure what we 
want for timeouts, if we want to warn when we override, etc...

-- 
Jarod Wilson
jwilson@redhat.com



