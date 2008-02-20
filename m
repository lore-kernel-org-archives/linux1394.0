Subject: Re: Image interleave with juju stack and 2 cameras
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47BB4F74.9060202@s5r6.in-berlin.de>
References: <47BB0F99.3080101@control.lth.se>
	<1203446333.28871.8.camel@aries.csail.mit.edu>
	<47BB4F74.9060202@s5r6.in-berlin.de>
Date: Wed, 20 Feb 2008 02:22:37 -0500
Message-Id: <1203492157.21593.10.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, 2008-02-19 at 22:51 +0100, Stefan Richter wrote:
> I quickly browsed the code and am wondering:  Isn't the code actually 
> limited to one stream per file handle?  I.e. shouldn't it be possible to 
> allocate multiple streams by opening multiple character device files, or 
> even by opening the same character device file multiple times?
> 
> (The two cameras have of course different character device files, and 
> thus it should be possible to have separate streams --- unless I 
> overlooked something.)

Yes, I think you're right.

In that case, the second workaround I suggested should solve the problem
completely.

-David




