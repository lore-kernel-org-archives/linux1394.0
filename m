Subject: Re: [PATCH] OHCI 1.0 Iso Receive support (juju), v3
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <47560512.3030203@redhat.com>
References: <47544E40.6060004@redhat.com> <4754741F.50505@s5r6.in-berlin.de>
	<4755C9F7.6090700@s5r6.in-berlin.de>  <47560512.3030203@redhat.com>
Date: Tue, 04 Dec 2007 21:21:30 -0500
Message-Id: <1196821290.16766.5.camel@pisces.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tue, 2007-12-04 at 20:55 -0500, Jarod Wilson wrote:
> Yuk. Getting libdc1394 and coriander onto a test box was on my todo list 
> for today. I did that much, but haven't had much of any success actually 
> using them -- you got further than I did. With libdc1394 2.0.0-rc7 and 
> coriander 2.0.0-rc5, coriander at least recognizes my camera (Apple 
> iSight) and can talk to it enough to start up iso transmission, but as 
> soon as I hit receive, coriander silently exits. The latest cvs 
> coriander and svn libdc1394 result in an immediate segfault when I start 
> up coriander. :\
> 

Both coriander and libdc1394 have been undergoing heavy development over
the last few weeks.  Based on both of your tests, clearly there is work
to be done to bring them back to stability.

If you are getting segfaults, backtraces would be greatly appreciated.

Also, you may not know this, but libdc1394 will always compile in "old
stack" mode by default.  It does not detect the right stack at runtime.
If you run it compiled for the old stack, but running with juju, it may
look okay at first (because it's using raw1394), but that is not a
supported configuration, and bad things will happen if you try to
actually capture.

If you want to use juju with libdc1394, you should compile with:
./configure --with-juju-dir=/usr/include

You may need to replace /usr/include with a different path if your juju
headers are not in /usr/include/linux

Thanks,

David




