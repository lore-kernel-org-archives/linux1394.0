From: Jarod Wilson <jarod@redhat.com>
Subject: Re: libraw1394-2.0.1?
Date: Mon, 8 Dec 2008 13:59:18 -0500
References: <20081201212732.GH2348@ltw.loris.tv>
	<27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
	<493D68FC.20108@s5r6.in-berlin.de>
In-Reply-To: <493D68FC.20108@s5r6.in-berlin.de>
MIME-Version: 1.0
Message-Id: <200812081359.19133.jarod@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Monday 08 December 2008 13:35:40 Stefan Richter wrote:
> Dan Dennedy wrote:
> > I want to address most of these before the next release.
> [...]
> 
> Jarod mentioned an issue with shutting down and then (unsuccessfully)
> restarting an iso stream.  This is another thing which could perhaps be
> fixed quickly, unless there is a kernel bug hiding behind it.

I *think* I might have a fix for this one, in libraw1394's juju code,
should have it tested in just a few hours.

-- 
Jarod Wilson
jarod@redhat.com



