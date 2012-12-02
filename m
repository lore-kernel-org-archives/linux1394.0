Date: Sun, 2 Dec 2012 09:01:49 -0800
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH 2/3] staging/fwserial: Limit tx/rx to 1394-2008 spec
	maximum
Message-ID: <20121202170149.GE7858@kroah.com>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
	<20121201152742.5a75dc71@stein> <1354378232.2531.65.camel@thor>
	<1354412654.2531.123.camel@thor>
MIME-Version: 1.0
In-Reply-To: <1354412654.2531.123.camel@thor>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Sat, Dec 01, 2012 at 08:44:14PM -0500, Peter Hurley wrote:
> On Sat, 2012-12-01 at 11:10 -0500, Peter Hurley wrote:
> > ....
> > Fair enough (although there is a 1:1 correspondence, if not
> > equivalence).
> ....
> > Ok, I'll take out the lower clamp.
> ....
> > I didn't know that. I'll add that comment to the function.
> ...
> > Ok. I'll rip out the bandwidth limit logic.
> 
> Stefan or Greg,
> 
> Should I fold these additional changes into this patch with a
> longer-than-normal commit message or send these specific changes as they
> are on my tree (as 2 additional commits)?

Whatever you feel is best to do, I'll defer to you here.

thanks,

greg k-h



