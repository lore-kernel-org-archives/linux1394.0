Message-Id: <200402022148.i12Lminl008108@einhorn.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: raw1394 bandwidth allocation
In-Reply-To: <20040201140737.5b9ec345.hvilleneuve@cvds.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 13:49:11 2004
Content-Type: TEXT/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On  1 Feb, Hugo Villeneuve wrote:
> I think that bandwidth and isochronous channels allocation should
> go in the kernel. I work with FireWire audio devices, and sometimes
> the streaming application would crash or hangs. Then, when I want
> to restart it, I need to power off and then on the device, or
> generate a bus reset to free the resources in order to be able to
> stream audio again on that device. In fact, I ended up putting a
> "bus reset" button on the gui as a very ugly "hack" to free the
> resources.

So we have the two requested features for raw1394:
a) unattended reallocation of iso resources within 1000ms after
   a bus reset;
b) unattended deallocation of iso resources, associated with an
   fd, as soon as the fd is closed.
Resources mean channels and bandwith here.

(If both features were active, a hanging application like Hugo's
would of course just need to be killed in order to free the
resources. A bus reset won't be effective for this task.)

Both features would put some assumptions about applications into
the kernel:
a) The resources are still desired after any type of bus reset.
b) The agent that allocated the resources is also the one using
   them and the one intrinsically responsible for freeing them.

Manfred pointed out that especially (b) is not true for all types
of iso applications. It is also clearly mentioned in Andreas
Bombe's libraw1394 documentation at www.linux1394.org. If at all,
it can hence only be made available as an *option*, triggered by
the agent that allocates the resources. That would be a run-time
option, not a kernel compilation option or module load option.
It seems as if (a) should also be a run-time option.

Here is a problem with (a):
If for some reason the reallocation fails, a responsible agent
has to ensure that the respective transfer is stopped. Therefore
the layer that is made responsible for resource reallocation must
learn which transmissions belong to these resources and how to
shut them down properly. I am not familiar with any of the iso
protocols but it sounds to me a bit too heavyweighted to put this
into the kernel.

I still do not see why userspace code should be unable to
implement a proper bus reset handler that takes the necessary
actions within the 1000ms. After all we are talking about
application programs here that are designed to handle streamed
data. I actually think that as soon as libraw1394 provides
properly documented utility functions for allocation and
deallocation of channels and bandwith, there is not much reason
left for application programmers to refrain from implementing
protocol-conforming channel & bandwith management. (Note that the
app programmer must know what protocol-conforming means for his
application. Neither the raw1394 kernel driver nor even the
libraw1394 userspace library could know this.)

And here is a problem with (b):
Arne stated he wants utility functions for resource allocation in
libraw1394, but no automated allocation. But (b) means that
resources would become strictly associated with an fd. Therefore
a layer that makes an fd available for an operation must also
ensure that certain allocated resources and the fd actually
belong to the same operation.

In other words, consistency between resource management and
transmission control should be guaranteed in one and the same
layer. The request to implement this layer in userspace, not in
kernel, might be justified from the standpoint of maintenance and
versatility, IMO.

Then again, I never implemented an iso app myself. Please take no
offence from possibly unqualified remarks above.
-- 
Stefan Richter
-=====-=-=-- --=- ---=-
http://arcgraph.de/sr/




