Message-ID: <3DB5B0E2.9080302@softwarekombinat.de>
From: Norbert Wagner <nw@softwarekombinat.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: Best way to iso receive in kernel space?
References: <20021022145345.B8137@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 13:22:03 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> * Norbert Wagner (nw@softwarekombinat.de) wrote:
> 
>>Is the new rawiso - interface someone mentioned on the list something I might be 
>>able to use? ( Didn't have a look at it by now )
> 
> 
> Yes, definitely! The exisitng raw1384 ISO API is IMHO broken and
> non-functional. Please try rawiso...

Thank's, I'll have a look at tomorrow!

> Note that rawiso puts all of the protocol handling in
> user-space. dv1394 etc. will be replaced with a small user-space
> library that handles the packetization. It is much simpler and safer
> to handle this stuff outside the kernel. (I hope V4L2 allows drivers
> to be implemented in user space?)

Mmmh, no, AFAIK it doesn't. You have to provide a device node which conforms to 
the V4L2 specification. There is no way to provide a device from userspace, is 
there?

But perhaps I can find some hooks to use your module "from the inside", or I try 
to find a way to somehow provide a v4l2 device from userspace...
As V4L2 uses some kind of ringbuffer, too, it might be possible to let the 
raw-iso buffer be in fact the v4l2 buffer.  I'll know after I looked at the code...

If dv1394 will be pure userspace, the second approach is the better one anyway, 
I think: It will provide an easy way to create a dv1394 -> V4L2 adapter.

I'll post on the V4L2 list about this topic, perhaps they have a good ( existing 
  ) solution.

> rawiso should be portable to other kinds of 1394 cards, but it is only
> implemented on ohci at the moment.
> I've been neglecting the rawiso code for a while so I'll try to find
> time to work on it ASAP. I am going to make a few minor changes to the
> API (to better hide the layout of the ringbuffer from applications),
> check that a PCILynx implementation looks possible (thoguh I don't
> have specs or hardware so I can't actually write it), and then we'll
> see about merging it.

If there's something I can help you with - I currently have the time to do so...

Regards,
Norbert







