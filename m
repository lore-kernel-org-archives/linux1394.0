From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030303081230.A3238@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se> <20030302181625.B2019@morpheus> <1046651483.10533.16.camel@insanity.tek.net> <20030302202712.A2204@morpheus> <1046692568.10526.58.camel@insanity.tek.net>
Mime-Version: 1.0
In-Reply-To: <1046692568.10526.58.camel@insanity.tek.net>; from rah@bash.sh on Mon, Mar 03, 2003 at 11:56:08AM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar  3 05:16:19 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Bob Ham (rah@bash.sh) wrote:
> And on that, how do you intend on organising the library?  What will be
> calling the callbacks?  I assume they'll be originating from a dma
> engine interrupt at some point?  You mentioned a "manual streaming" API;
> how would that differ?

There are a couple layers of architecture here. The 1394 PCI hardware
drivers are of course in the kernel. The primary kernel interface for
1394 functions is exposed by the module raw1394.o (there are some
other 1394 modules but their importance is fading as raw1394 gains
functionality). 

User-space applications don't talk to raw1394.o directly, they call
libraw1394, a user-space library, which in turn talks to the
kernel. libraw1394 exists because the kernel-side interface is by
necessity a bit ugly, and it's better to provide a clean API from the
user side than bloat the kernel with one. I think ALSA uses the same
idea now.

Any 1394-based application can use libraw1394 directly. libiec61883
will also be a client of libraw1394. It will encapsulate the common
code for handling IEC 61883 isochronous streams (DV, MPEG-2, AMDTP,
etc), so that individual applications don't need to worry about the
details.

A libiec61883-based application might communicate only with
libiec61883, although it might also need to call some lower-level
libraw1394 APIs for various things.

Now down to details. libraw1394 offers "rawiso," an API for
transmitting and receiving isochronous streams. (there is also a
"legacy" isochronous API that existed long before rawiso, but its
functionality is very limited - we keep it around for
backwards-compatibility reasons).

With the the rawiso API, your application spends most of its time
sitting in a loop (as do most libraw1394-based applications):

<set up isochronous stream and packet handler>
<start transmission>

while(1) {
	raw1394_loop_iterate();
}

raw1394_loop_iterate() waits on a file descriptor in the kernel. When
enough space opens up in the transmission buffer, the 1394 card will
send an IRQ that wakes libraw up. At this point you have to write the
next few packets of data (e.g. audio samples) into the DMA buffer and
then tell the kernel to queue those packets for transmission.

(obviously you need to accomplish this before the buffer runs
completely empty, to avoid dropping any packets)

In the current "streaming" API, packet transmission is driven by a
callback. During the initial set-up process (raw1394_iso_xmit_init()),
you provide a pointer to a "packet handler" function. This packet
handler will be called from inside raw1394_loop_iterate(), once for
each empty slot in the buffer. e.g. if the DMA buffer has space for
three new packets when raw1394_loop_iterate() wakes up, the packet
handler will be called three times. The packet handler is provided
with the address in the DMA buffer where the packet's data payload
needs to be written.

This is the underlying rawiso API. libiec61883 will provide a thin
layer on top of it; instead of working with raw packets, it will work
with DV frames, MPEG-2 packets, or AMDTP audio samples. In the case of
AMDTP, libiec61883 will install its own rawiso packet handler that in
turn calls a handler provided by the application. libiec61883 will
call this application handler to say, "hey, please give me the next
1234 (or however many) samples of audio," and it will pass a pointer
to a buffer where the samples need to be written.

So with the current callback-based API, libiec61883 applications will
just need to provide a handler that can be called to produce more
data, and sit in a loop around loop_iterate(). (of course raw1394 and
libiec61883 will optionally tell you the file descriptor if you want
to select() or poll() on multiple I/O sources).

One issue that has come up with the callback-based API designs is that
applications will generally have to buffer data internally, and then
copy it into the API-supplied DMA buffer when the handler is
called. e.g. say you're writing a program that plays MP3 files over
AMDTP. You can't predict ahead of time how many samples libiec61883
will ask for, so you have to decode a bunch of audio samples and store
them in some kind of buffer. Then when libiec61883 calls your handler,
you have to copy those samples from your application's buffer into the
DMA buffer.

Ideally, it would be best if your application could decompress the
audio samples directly into the DMA buffer, without first storing them
somewhere else and copying them in. This would reduce CPU and memory
usage, as well as cache footprint. To enable this I am considering an
alternative to the callback-based "streaming" API - instead of
raw1394_loop_iterate() calling an application-supplied handler, I
would allow the application to take full control over the DMA buffer.

So instead of "while(1) { raw1394_loop_iterate(); }" as above, the
application might look (hypothetically) more like this:

while(1) {
	raw1394_loop_iterate(); // wait for buffer space to open up

	int n_packets = raw1394_iso_buffer_space();

	for(int i = 0; i < n_packets; i++) {
		<write packet data into the DMA buffer>
		raw1394_iso_queue_packet(buf, len, etc...);
	}
}

The main difference is that you can write data into the DMA buffer at
any time, not just from within a callback. So you can use the DMA
buffer to build up video frames, or audio samples, or whatever, and
transmit them over 1394 without copying the data at all. e.g. in our
hypothetical MP3 player, we could decompress the audio samples
directly into the DMA buffer without needing to store them somewhere
else.

If you want more background on rawiso, check the linux1394-devel list
archives - we've discussed it extensively here, and posted a bunch of
sample code.

Regards,
Dan



