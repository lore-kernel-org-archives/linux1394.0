Subject: Re: [libdc] EINTR and DC1394_CAPTURE_POLICY_WAIT
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <1205462661.5926.16.camel@spiff>
References: <47D58576.403@astraw.com>
	<1205177068.12829.15.camel@aries.csail.mit.edu>
	<1205286525.5922.10.camel@spiff>	<1205287774.12500.2.camel@pisces.mit.edu>
	<1205290554.5922.73.camel@spiff> <47D7DCB9.9050002@s5r6.in-berlin.de>
	<1205462661.5926.16.camel@spiff>
Date: Thu, 13 Mar 2008 23:14:25 -0400
Message-Id: <1205464465.11259.5.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: libdc1394-devel <libdc1394-devel@lists.sourceforge.net>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, 2008-03-14 at 11:44 +0900, Damien Douxchamps wrote:
> We should still patch libdc1394 for compatibility with
> older kernels.
> 

The workaround is already checked into libdc1394.  Since we'll have to
leave the workaround in place regardless, I figure it's better to not
touch the video1394 code at all.

-David




