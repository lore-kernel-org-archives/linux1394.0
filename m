Subject: Re: [PATCH] [libraw1394] Check for EINTR in loop_iterate
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <27dd34e60803261017y20684fa2idf158d29184dc902@mail.gmail.com>
References: <47EA5BA2.9020704@southpole.se>
	<27dd34e60803261017y20684fa2idf158d29184dc902@mail.gmail.com>
Date: Wed, 26 Mar 2008 15:31:03 -0400
Message-Id: <1206559863.11034.6.camel@aries.csail.mit.edu>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Jonas Bonn <jonas@southpole.se>, linux1394-devel@lists.sourceforge.net

On Wed, 2008-03-26 at 10:17 -0700, Dan Dennedy wrote:

> I am not yet denying it, but I am wondering why that problem has gone
> undetected for literally years. Did something change in kernel to
> allow this to happen? What kernel version(s) are you seeing this on?
> 

It has probably not been reported before because many users use the
signal() function to catch signals.  This automatically passes the flag
SA_RESTART to the lower levels, meaning that most functions like read()
and write() will never return EINTR but will instead be automatically
restarted by glibc.

When using sigaction(), you have to manually specify the SA_RESTART flag
if you want the same behavior as signal().

Jonas, I suspect if you add SA_RESTART to your sigaction() invocation,
the problem will go away for you.

However, it's still probably a good idea to handle EINTR more gracefully
in libraw1394, at least so it doesn't result in a crash.

-David






