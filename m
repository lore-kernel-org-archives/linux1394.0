Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030303081230.A3238@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
	 <20030302181625.B2019@morpheus>
	 <1046651483.10533.16.camel@insanity.tek.net>
	 <20030302202712.A2204@morpheus>
	 <1046692568.10526.58.camel@insanity.tek.net>
	 <20030303081230.A3238@morpheus>
Message-Id: <1046802721.8603.81.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 10:33:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-03-03 at 13:12, Dan Maas wrote:

> User-space applications don't talk to raw1394.o directly, they call
> libraw1394, a user-space library, which in turn talks to the
> kernel.

> Now down to details. libraw1394 offers "rawiso," an API for
> transmitting and receiving isochronous streams. (there is also a
> "legacy" isochronous API that existed long before rawiso, but its
> functionality is very limited - we keep it around for
> backwards-compatibility reasons).
> 
> With the the rawiso API, your application spends most of its time
> sitting in a loop (as do most libraw1394-based applications):
> 
> <set up isochronous stream and packet handler>
> <start transmission>
> 
> while(1) {
> 	raw1394_loop_iterate();
> }

Cool.  I'd gathered a lot of this from browsing the source but thanks
for filling in the blanks :)

> raw1394_loop_iterate() waits on a file descriptor in the kernel. When
> enough space opens up in the transmission buffer, the 1394 card will
> send an IRQ that wakes libraw up. At this point you have to write the
> next few packets of data (e.g. audio samples) into the DMA buffer and
> then tell the kernel to queue those packets for transmission.

Just to let you know, in a jack driver's wait function (which will just
call amdtp_loop_iterate or whatever,) you can't call malloc, or any
other function that may block for a long time (eg, free, strdup, and
obviously not pthread_mutex_lock, which the other functions boil down to
anyway.)  Obviously, tho, calling select to block until the kernel tells
you there's data is what's most likely to happen, and that's what you've
got to do but outside of that, no blocking functions are allowed.  These
are constraints for real-time code, which jack places on a lot of the
code it uses.

If you could bear this in mind it would make things a lot easier down
the road.  If it's a serious thorn in your side, ignore the constraints
and I'll figure out a way to get real-time performance later.  Eg, if
it's mallocing a CIP struct or something, change it to use a statically
allocated pool with enough space for whatever throughput it's
expecting.  This may need some boolean constrain_to_real_time arguments
about the place or something.


> This is the underlying rawiso API. libiec61883 will provide a thin
> layer on top of it; instead of working with raw packets, it will work
> with DV frames, MPEG-2 packets, or AMDTP audio samples. In the case of
> AMDTP, libiec61883 will install its own rawiso packet handler that in
> turn calls a handler provided by the application. libiec61883 will
> call this application handler to say, "hey, please give me the next
> 1234 (or however many) samples of audio," and it will pass a pointer
> to a buffer where the samples need to be written.

How do you go about recieving packets?  Ideally for jack, it will be
told "hey, please give me the next X samples, and take the X samples
that I've got for you," where X is some constant value that has been
provided before hand.

> One issue that has come up with the callback-based API designs is that
> applications will generally have to buffer data internally, and then
> copy it into the API-supplied DMA buffer when the handler is
> called. 

Fortunately, jack is itself a callback-based API which is good as I
won't have to wait for the streaming API :)

On a more practical note, are you going to put the library into a
subversion repository while you're working on it?  I'm eager to get
going.. I just need some .h files :)

Bob

-- 
Bob Ham <rah@bash.sh>




