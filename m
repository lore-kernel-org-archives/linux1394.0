Message-ID: <47BC51C9.6000102@control.lth.se>
Date: Wed, 20 Feb 2008 17:14:01 +0100
From: Anders Blomdell <anders.blomdell@control.lth.se>
MIME-Version: 1.0
Subject: Re: Image interleave with juju stack and 2 cameras
References: <47BB0F99.3080101@control.lth.se>	<1203446333.28871.8.camel@aries.csail.mit.edu>
	<47BC48A1.2010105@control.lth.se>
In-Reply-To: <47BC48A1.2010105@control.lth.se>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>
Cc: linux1394-devel@lists.sourceforge.net

Anders Blomdell wrote:
> David Moore wrote:
>> On Tue, 2008-02-19 at 18:19 +0100, Anders Blomdell wrote:
>>> Resend of (almost identical) message sent to linux1394-user, please bear with me.
>>>
>>> Anders Blomdell wrote:
>>>> When using the juju stack, linux-2.6.25-rc2 libdc1394-2.0.1, libraw1394-1.3.0
>>>> and 2 identical basler cameras, a program that essentially runs the loop below
>>>> (error handling and initializations omitted for clarity), data from the two
>>>> cameras gets mixed in the returned images, when running the old firewire stack
>>>> (same versions of libdc and libraw, but not configured --with-juju-dir), images
>>>> from the two cameras are separated. Does anybody have an idea of where to start
>>>> to fix this problem?
>> The main problem is that juju currently only supports a single iso
>> stream at a time.  I think the way it's implemented now, if you request
>> a second stream, it just hands you back the context for the first
>> stream.  I'm actually surprised it didn't cause your application to
>> crash when doing this.
>>
>> The second problem is that iso channel allocation in libdc1394 for juju
>> is not implemented (all cameras currently get channel 0).  You can solve
>> this manually, by specifying channel 0 for your first camera and channel
>> 1 for the second camera using dc1394_video_set_iso_channel().  But that
>> still won't solve the first problem.
> As far as I can understand, what is needed is to somehow set
> _platform_camera_t.iso_channel (dc1394/juju/juju.h) to different values for
> different cameras, dc1394_video_set_iso_channel() is defined in
> ./dc1394/control.c and seems only to be concerned with setting camera registers.
> The attached patch together with a call to
> dc1394_iso_allocate_channel(camera, 1<<iso_channel, &dummy) in my program makes
> both cameras capture data, but in the dc1394/linux/capture.c a call to
> dc1394_video_set_iso_channel is done in platform_capture_setup, should this be
> done in dc1394/juju/capture.c as well (and if so, how do we separate which iso
> channel that is used for which camera)?
> 
>> The short answer is that if you want to use multiple cameras at once,
>> you should use the old stack.
>>
>> If you want to help add the feature, take a look at line 681 of
>> drivers/firewire/fw-cdev.h in the function ioctl_create_iso_context().
>> I think it's just some book keeping that needs to be added.  The low
>> level OHCI support already can handle multiple streams.
> To summarize:
> 
> * I have got two cameras working without changes to the juju firewire stack, it
> seems like the only thing needed to get this to work, is to pass different
> request->channel values to ioctl_create_iso_context
> * I'm still at loss of where juju._platform_camera_t.iso_channel should be
> assigned (and what bookkeeping needs to be done between different
> programs/different firewire cards).
> 
> Further advice is badly needed!
After some more thought, I think that the simplest and least error prone way to
handle iso channel allocations, is to modify ioctl_create_iso_context
(drivers/firewire/fw-cdev.c) to assign request->channel an unique value iff it
contains a suitable magic value (if it hadn't been defined as a __u32, -1 would
have been a possible choice).

This could be implemented by having a 64 bit bitfield containing allocated
channels added to the 'struct fw_card', and protect access to it with th
fw_card.lock.

Comments most welcome!

Regards

Anders Blomdell

-- 
Anders Blomdell                  Email: anders.blomdell@control.lth.se
Department of Automatic Control
Lund University                  Phone:    +46 46 222 4625
P.O. Box 118                     Fax:      +46 46 138118
SE-221 00 Lund, Sweden



