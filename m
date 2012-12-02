Date: Sun, 2 Dec 2012 11:05:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/3] staging/fwserial: Limit tx/rx to 1394-2008 spec
	maximum
Message-ID: <20121202110523.1caa99e4@stein>
In-Reply-To: <1354412654.2531.123.camel@thor>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
	<20121201152742.5a75dc71@stein> <1354378232.2531.65.camel@thor>
	<1354412654.2531.123.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, linux1394-devel@lists.sourceforge.net

On Dec 01 Peter Hurley wrote:
> Stefan or Greg,
> 
> Should I fold these additional changes into this patch with a
> longer-than-normal commit message or send these specific changes as they
> are on my tree (as 2 additional commits)?

I don't have a preference nor a say as far as drivers/staging/ is
concerned.

A general rule is that one patch implements one logical change.  This would
be accomplished either by this patch plus two additional ones, or by two
patches which replace this one.
-- 
Stefan Richter
-=====-===-- ==-- ---=-
http://arcgraph.de/sr/



