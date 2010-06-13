Message-ID: <4C14C870.3040909@s5r6.in-berlin.de>
Date: Sun, 13 Jun 2010 14:00:48 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire-cdev extensions: multiple iso contexts per fd (was Re: An
	API deficiency)
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com> <4BEA5C30.5030202@ladisch.de>
	<4BEA6266.7060105@s5r6.in-berlin.de> <4BF10F08.20204@ladisch.de>
In-Reply-To: <4BF10F08.20204@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net, Jay Fenlason <fenlason@redhat.com>

Clemens Ladisch wrote:
> Stefan Richter wrote:
>> Clemens Ladisch wrote:
>>> Jay Fenlason wrote:
>>>> As a user, I'm still annoyed about having to open the device multiple
>>>> times in order to stream data in both directions, and having to close
>>>> and reopen the device in order to change what ISO channel I stream on.
>>> These restrictions are not consequences of the cdev API, so it shouldn't
>>> be to hard to change iso contexts to be managed with struct
>>> client_resource.
>> Jay sent a patch a while ago that implements multiple iso contexts per FD.
>> http://user.in-berlin.de/~s5r6/linux1394/work-in-progress/firewire-multiple-iso-dma-contexts.patch
> 
> Okay, patches with IDR following.
> 
>>> Stefan, would you accept such a patch?
>> It would make the API more logical and easier to use.  But the diffstat
>> is another factor.
> 
>  include/linux/firewire-cdev.h |   13 +
>  drivers/firewire/core-cdev.c  |  312 ++++++++++++++++++++++++++--------
>  2 files changed, 254 insertions(+), 71 deletions(-)

(core-cdev.c's current size is about 1500 lines of code.  So this is
+12% LOC in core-cdev.c.)

To Jay's arguments for more flexible iso context lifetimes:

The necessary close()-and-open() to destroy-and-create an iso context
(e.g. when channel is to be changed) is surely a nuisance, AFAICS because
  - a suitable file has to be looked up (this is a non-issue though if
    the assumption is made that root won't rename /dev/fw* before they
    are deleted)
  - the usual error handling cascade becomes a bit longer, epoll fds
    might have to be modified etc..
However, all of this is just trivial boilerplate code that can all be
wrapped into a pair of create/destroy functions that you write once and
then forget about their details.

Regarding the open() part of the issue:  I suppose that multi-threaded
application programs would want to maintain multiple fds anyway, i.e.
separate fds for device control and iso resource management etc. on one
hand and for each isochronous stream on the other hand, so that there
are separate event queues/ event loops.  (But I am not a userspace
programmer, so what do I know?)

Now, what is the cost of ex Jay's, now Clemens', extensions to
firewire-cdev to make iso context management more convenient to clients?

  - The "switch channel problem" would be addressed by patch 1/3 in this
    thread, "firewire: cdev: allow destroying the iso context", if there
    is no need to change the buffer size connected with this issue.

    This patch is simple and small, but incomplete:  It is prone to race
    conditions, as commented earlier today.  To prevent these race
    conditions, either patch 2/3 needs to be applied too, or some
    reference counting similar to that in 2/3 or atomic state switching
    needs to be added.  Still, even with such race fixes, runtime costs
    should be close to 0 and code footprint moderate.

  - The "serve multiple streams but all with a single fd" problem would
    be addressed by patch 2/3 in this thread, "firewire: cdev: allow
    multiple iso contexts".  Patch 3/3, "firewire: cdev: allow multiple
    iso buffers" should be added too because a client would normally
    not know beforehand the necessary total buffer size for all streams
    that it is going to receive or transmit.

    These patches look complete and correct to me; they bring the bulk
    of above mentioned +12% LOC.  They bring runtime costs due to
    increased kernel text size and, more importantly, additional CPU
    utilization --- especially CPU cache misses --- in the queue_iso
    path:  Iso context instances need to be lookup up in the IDR,
    iso buffer instances need to be looked up in the VMA.

    But I guess this additional overhead is not going to be measurable
    on average machines.  I will try to run a few simple tests with
    dvgrab perhaps.

Comments?

(Since Jay and Clemens went through the trouble of writing the patches,
I guess they want them in.  I guess others appreciate it too if a little
addition to the kernel simplifies userspace application implementations.
OTOH I am sure that those who had or will have to trouble-shoot
isochronous I/O issues had or will have a need to look at the kernel
implementation too, and at that moment every LOC that can be avoided
counts. --- I myself just work in the kernel and occasionally in
libraw1394, and thus am not quite interested in these kernel additions,
personally. :-)
-- 
Stefan Richter
-=====-==-=- -==- -==-=
http://arcgraph.de/sr/



