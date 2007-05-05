Message-ID: <59ad55d30705041732j4ebfd707ra9ea972fe726d976@mail.gmail.com>
Date: Fri, 4 May 2007 20:32:31 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: driver stack To-Do items
In-Reply-To: <463B172C.5030705@joow.be>
MIME-Version: 1.0
References: <463B0056.7080306@s5r6.in-berlin.de> <463B172C.5030705@joow.be>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On 5/4/07, Pieter Palmers <pieterp@joow.be> wrote:
> Stefan Richter wrote:
> > I wanted to call this post "Juju To-Do items" at first, but this list is
> > rather about what has to be done to pull the mainline stack out of
> > production, not exactly about how to put Juju (the new alternative
> > stack) into production.
...
> For our application the current ISO api is suboptimal, and the one
> presented by the Juju kernel stack looks a lot better:
> * separate header & data buffer instead of packet callbacks
> * more efficient and predictable buffering as we can operate directly oo
> the OHCI BMA buffer instead of having intermediate buffering at the
> audio and 1394 level. We could convert the data directly from the audio
> application's buffer into the OHCI DMA buffer. Now we need intermediate
> buffering to serve the callbacks. The buffer sizes we are dealing with
> can go as low as 32 audio frames, being 4 ISO packets.
>
> What are the plans for alternative access methods through libraw?

I've been thinking about how to expose the new juju features and
there's two approaches: 1) write a new juju library, or 2) extend
libraw1394.

I've been going back and forth on this, but I ended up favouring 2).
libraw1394 is a known API, we'll need to share some entry points
anyway, and distributions and users won't have to learn about a new
dependency.  I have two features I'd like to add to libraw1394:

 a) device disovery and raw1394_device_t.  I'm thinking of a callback
to notify applications of hotplug events and a new data type that
represents a device on the bus.  This comes with read/write/lock
wrappers that operate on the device.  Alternatively we could just do a
raw1394_create_device(int fd), where the application is responsible
(using HAL) for discovering the devices.  Or both.

 b) Access to the new iso streaming features.  We need a way to get a
pointer to the mmap'ed buffer, and something like raw1394_queue_iso()
function that adds a packet descriptor (either transmit or receive).
We probably need a buffer of packet descriptors in userspace that
fills up and flushed into the kernel, but we can provide and manual
flush function to let applications control buffering.  The motivation
behind this API is; 1) hiding all the ioctl data structures from
userspace 2) convenience, the library manages allocation and indexing
the list of packet descriptors, 3) buffering for efficiency, but the
flush function accomodates low latency applications too.

Sorry for the un-organized brain-dump here, I'm on my way out the door
but I just wanted to share what I'm thinking here.

thanks,
Kristian



