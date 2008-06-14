Message-ID: <20080614160423.26782.qmail@stuge.se>
Date: Sat, 14 Jun 2008 18:04:23 +0200
From: Peter Stuge <peter@stuge.se>
Subject: Re: [PATCH 2/2] ieee1394: Kconfig menu touch-up
References: <tkrat.e8d86d7d304b0005@s5r6.in-berlin.de>
	<tkrat.57b015762839f264@s5r6.in-berlin.de>
	<20080614150153.6186.qmail@stuge.se>
	<4853E995.1070200@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <4853E995.1070200@s5r6.in-berlin.de>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Sat, Jun 14, 2008 at 05:53:57PM +0200, Stefan Richter wrote:
> Peter Stuge wrote:
> > Should there be mention that libraw1394 always works with juju?
> 
> Currently there is only this in the help to the "New FireWire stack, 
> EXPERIMENTAL" prompt:
>    - the claim that it functionally replaces raw1394,
>    - the pointer to the migration document at the wiki.

Aye, good.


> A problem is that libraw1394 does _not_ work with juju out of the
> box, unless the user has a distribution which already supports it,
> i.e. Fedora, or Gentoo (with the need to set a use flag).  So, the
> current status of raw1394 vs. firewire-core can hardly be captured
> in a single sentence.

I should have typed "that new libraw1394" - point being that juju
doesn't need a specific raw1394 option in kernel config.

I know old 1394 is old and was curious enough to look into the help
and read all docs I could find because I'm starting something new,
but maybe other early adopters will dismiss juju because it looks
like it doesn't yet do raw1394. On the other hand, maybe you don't
want early adopters just yet. :p


> What we will definitely do is document libraw1394 v2 (or however
> the dual-stack capable release will be called) as a requirement of
> the new FireWire stack --- as soon as this library update will be
> available as a released version.

Yep.


//Peter



