Date: Mon, 22 Nov 2010 22:06:39 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: libraw1394 2.0.6 + linux2.6.36 - Zombie Device problem
Message-ID: <20101122220639.61335f07@stein>
In-Reply-To: <C5029C549AA03148AF1B73C0F27DC86D01A5E6B9@mse2003.vanteonrdc.vanteon.com>
References: <C5029C549AA03148AF1B73C0F27DC86D01A5E6B9@mse2003.vanteonrdc.vanteon.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Thireos, Mike" <mthireos@vanteon.com>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 22 Thireos, Mike wrote:
> I am using the latest libraw2.0.6 and the 2.6.36 kernel and am having
> problems after bus resets from adding or removing nodes.
> 
> The behavior I see is:
> 
> 1.      Files are left in the /dev/fw* folder after devices are removed.
> Libraw1394 attempts to use this old files and has errors performing
> asynch transfers using them. Further, I have see the stack incorrectly
> detect a second local interface because of these zombie files.

This is a known old problem.  See the mail from B.J. Buchalter on
August 20 2009, or the proposed patches from P. Hurley on October 27
this year.  (I still have to look closer at these patches.)

> When these files are left over, the firewire-core.ko cannot be removed.

I suppose this is because the files are still open.

> The only way to fix it is a reboot.

Does lsof /dev/fw* show something?

> I can reproduce the issue just
> running testlibraw that I modified to run in an endless loop, blocking
> on iterate.
> 
> 2.      Even when no additional files are left in the /dev/fw* folder, I
> have seen my address registration get removed, and I can no longer
> receive asynch data. It looks like the driver is "destroying all nodes"
> before this happens but I don't receive any special events in user space
> to detect any problem other than a bus reset. I assume that my port
> handle is still valid after bus reset if I can successfully call
> loop_iterate and select on the epoll descriptor.

To get to know about device removal, firewire-cdev clients currently
need to use poll and check for EPOLLHUP in the events.

libraw1394 clients are out of luck until libraw1394 gets fixed.
-- 
Stefan Richter
-=====-==-=- =-== =-==-
http://arcgraph.de/sr/



