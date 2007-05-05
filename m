Message-ID: <463C5A44.6070206@joow.be>
Date: Sat, 05 May 2007 12:19:48 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: driver stack To-Do items
References: <463B0056.7080306@s5r6.in-berlin.de> <463B172C.5030705@joow.be>
	<59ad55d30705041732j4ebfd707ra9ea972fe726d976@mail.gmail.com>
In-Reply-To: <59ad55d30705041732j4ebfd707ra9ea972fe726d976@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@bitplanet.net>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

Kristian Høgsberg wrote:
> On 5/4/07, Pieter Palmers <pieterp@joow.be> wrote:
>> Stefan Richter wrote:
>> > I wanted to call this post "Juju To-Do items" at first, but this 
>> list is
>> > rather about what has to be done to pull the mainline stack out of
>> > production, not exactly about how to put Juju (the new alternative
>> > stack) into production.
> ...
>> For our application the current ISO api is suboptimal, and the one
>> presented by the Juju kernel stack looks a lot better:
>> * separate header & data buffer instead of packet callbacks
>> * more efficient and predictable buffering as we can operate directly oo
>> the OHCI BMA buffer instead of having intermediate buffering at the
>> audio and 1394 level. We could convert the data directly from the audio
>> application's buffer into the OHCI DMA buffer. Now we need intermediate
>> buffering to serve the callbacks. The buffer sizes we are dealing with
>> can go as low as 32 audio frames, being 4 ISO packets.
>>
>> What are the plans for alternative access methods through libraw?
> 
> I've been thinking about how to expose the new juju features and
> there's two approaches: 1) write a new juju library, or 2) extend
> libraw1394.
> 
> I've been going back and forth on this, but I ended up favouring 2).
> libraw1394 is a known API, we'll need to share some entry points
> anyway, and distributions and users won't have to learn about a new
> dependency.  I have two features I'd like to add to libraw1394:
> 
> a) device disovery and raw1394_device_t.  I'm thinking of a callback
> to notify applications of hotplug events and a new data type that
> represents a device on the bus.  This comes with read/write/lock
> wrappers that operate on the device.  Alternatively we could just do a
> raw1394_create_device(int fd), where the application is responsible
> (using HAL) for discovering the devices.  Or both.
I would prefer a system where I wouldn't have to care about HAL.

> 
> b) Access to the new iso streaming features.  We need a way to get a
> pointer to the mmap'ed buffer, and something like raw1394_queue_iso()
> function that adds a packet descriptor (either transmit or receive).
> We probably need a buffer of packet descriptors in userspace that
> fills up and flushed into the kernel, but we can provide and manual
> flush function to let applications control buffering.  The motivation
> behind this API is; 1) hiding all the ioctl data structures from
> userspace 2) convenience, the library manages allocation and indexing
> the list of packet descriptors, 3) buffering for efficiency, but the
> flush function accomodates low latency applications too.
Sounds good. But the problem for me ATM is that I don't have a clear 
view on our needs regarding this API (yet). I've written everything 
around the current raw1394 API and that has resulted in me the 
loop_iterate() way. The best way for me to exit this is usually to just 
give it a try (i.e. try and use the new stuff), and then see what 
happens. But I don't have the time to do that at the moment.

I think that it might be a good idea to keep a new API volatile until it 
is used, so that we don't need workarounds for possible API 
shortcomings. I think I can commit myself to porting the FreeBoB/FFADO 
code over the summer (starting mid-july).


Greets,

Pieter



