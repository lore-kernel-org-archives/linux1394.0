From: Bill Fink <billfink@mindspring.com>
Subject: Re: Latest dv1394 driver breaks using xine to view "live" DV streams
Message-Id: <20030518145342.31033ca5.billfink@mindspring.com>
In-Reply-To: <200305181830.h4IIU0aQ024180@hirsch.in-berlin.de>
References: <20030518171828.GH7136@phunnypharm.org>
	<200305181830.h4IIU0aQ024180@hirsch.in-berlin.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun May 18 11:54:19 2003
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Hi Stefan,

On Sun, 18 May 2003, Stefan Richter wrote:

> On 18 May, Ben Collins wrote to Bill Fink:
> > I would just do the checkout, and then you can do things like "svn up -r 530"
> > 
> > Also, you missed the part where you can go to the viewcvs interface and
> > download a tarball.
> 
> The "Jump to directory revision:" form does not work for me.
> As a workaround, edit the URL yourself:
> http://www.linux1394.org/viewcvs/ieee1394/branches/linux-2.4/?rev=900

It didn't work for me either.  Thanks for the tip, but I agree with
your next point that using the svn client is easier.

> (However, the svn client is more convenient. The last time I
> compiled it myself it was fairly easy to build. Plus, the viewcvs
> tarball did not contain expanded $Rev$ strings of the source
> files the last time I checked.)

It was fairly easy to build just the svn client.

> The branches/linux-2.4 directory did not exist in earlier
> revisions like 530. The relevant directory would be trunk then.

I figured that.  I was just using rev 530 as an example, and didn't
know exactly at what point the linux-2.4 branch was split off.

						-Thanks

						-Bill



