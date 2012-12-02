Message-ID: <1354412654.2531.123.camel@thor>
Subject: Re: [PATCH 2/3] staging/fwserial: Limit tx/rx to 1394-2008 spec
	maximum
From: Peter Hurley <peter@hurleysoftware.com>
Date: Sat, 01 Dec 2012 20:44:14 -0500
In-Reply-To: <1354378232.2531.65.camel@thor>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
	<20121201152742.5a75dc71@stein> <1354378232.2531.65.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux1394-devel@lists.sourceforge.net

On Sat, 2012-12-01 at 11:10 -0500, Peter Hurley wrote:
> ....
> Fair enough (although there is a 1:1 correspondence, if not
> equivalence).
....
> Ok, I'll take out the lower clamp.
....
> I didn't know that. I'll add that comment to the function.
...
> Ok. I'll rip out the bandwidth limit logic.

Stefan or Greg,

Should I fold these additional changes into this patch with a
longer-than-normal commit message or send these specific changes as they
are on my tree (as 2 additional commits)?

Peter




