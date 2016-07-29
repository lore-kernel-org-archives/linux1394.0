MIME-Version: 1.0
In-Reply-To: <20160729144030.5e24ad34@kant>
References: <nnfe87$kt0$1@ger.gmane.org> <1469793779.31541.4.camel@moe>
	<20160729144030.5e24ad34@kant>
From: "Matwey V. Kornilov" <matwey.kornilov@gmail.com>
Date: Fri, 29 Jul 2016 17:07:48 +0300
Message-ID: <CAJs94EaiZWCksiyELJE1Upss7_xYP=d-fg86VDHrAgKYcGX1Rw@mail.gmail.com>
Subject: Re: [libdc] isochronous bandwidth
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: libdc1394-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, Damien Douxchamps <ddsf@douxchamps.net>

2016-07-29 15:40 GMT+03:00 Stefan Richter <stefanr@s5r6.in-berlin.de>:
> On Jul 29 Damien Douxchamps wrote:
>> On Fri, 2016-07-29 at 14:21 +0300, Matwey V. Kornilov wrote:
>> > Could you recall me what happens when an application crashes after
>> > ieee1394 video stream is started?
>> > As far as I remember, bandwidth remains allocated and there is
>> > dc1394_reset_bus application to cope with it. Right?
>>
>> IIRC with anything but a really old kernel the bandwidth is freed when
>> the application exits/dies/crashes. I do remember using dc1394_reset_bus
>> but it seems to be in previous life...
>>
>> Could linux1394-devel confirm this?
>
> Confirmed.
>
> If the video1394 + libraw1394 backend is used, which is only possible on
> really old kernels, then an application crash will typically leave
> isochronous channel + bandwidth allocations in place.  Having software
> triggering a 1394 bus reset would clean that up.
>
> Nowadays, libdc1394 uses the "juju" backend an Linux.  In this backend,
> isochronous channel and bandwidth are allocated via the
> FW_CDEV_IOC_ALLOCATE_ISO_RESOURCE ioctl.  This ioctl guarantees that the
> kernel will deallocate previously allocated isochronous resources when the
> file descriptor is closed (if the application did not deallocate them
> itself before closing the file descriptor).  This covers also the case of
> a crash of the application.

Many thanks.
Then probably something strange has happened to me. I've been
restarting an application many times. Then the application just hangs
at dc1394 dequeue. Only dc1394_reset_bus helped to bring the things
back to the working state.

-- 
With best regards,
Matwey V. Kornilov
http://blog.matwey.name
xmpp://0x2207@jabber.ru



