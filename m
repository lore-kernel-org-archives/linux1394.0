From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: iso xmission and timing questions
Message-ID: <20030107210905.A20028@morpheus>
References: <3E1B612C.5070203@keyww.com> <20030107194753.A19838@morpheus> <3E1B7E93.1070006@keyww.com>
Mime-Version: 1.0
In-Reply-To: <3E1B7E93.1070006@keyww.com>; from tgriggs@keyww.com on Tue, Jan 07, 2003 at 05:27:47PM -0800
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan  7 18:10:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

* Travis Griggs (tgriggs@keyww.com) wrote:
> This is the part I'm still struggling with I guess. What if I want to 
> write 256 bytes. I fire up ...start(). My handler won't ever get 
> executed until I start calling loop_iterate(), right?

Correct.

> So while it starts "draining" the DMA buffer, there's really nothing
> to drain yet.

Well, my first explanation was a bit simplified :). What actually
happens is that a few packes are queued up before DMA starts. This is
controlled by the third argument to iso_xmit_start()
(prebuffer_packets). The first call to loop_iterate() will queue this
many packets before actually starting the transmitter... 

If you pass -1 for prebuffer_packets, the default is to queue up the
entire buffer (buf_packets) before starting transmission. If you pass
0 for prebuffer_packets, transmission will start immediately after you
queue the first packet.

> Then I do a loop_iterate(). I get a callback. I set the *len to 256,
> copy my bytes into *data, set some other flags. And then I'm done,
> right? Or will I potentially get other handler activations? What am
> I supposed to do in them? Why/when would it decide to do more
> handler activations?

You will continue getting handler activations as packets are
transmitted, which frees up buffer space... To stop transmission, you
can call iso_stop(), which will stop DMA immediately. (however you
must be careful to ensure that the buffer is actually flushed, hence
my suggestion of writing zero-byte packets)... If this proves to be a
common problem, I could add another API, say "iso_stop_sync()" , that
flushes the buffer before returning...

> I recognize that the rate is throttled. But isn't this then like
> blocked write() calls?

Yes, your understanding is correct. I see what you are getting at. You
are wondering why I don't just offer a blocking API that writes an
arbitrary amount of data...

Well, I *could* do this. (in fact the old isochronous API worked this
way). But I'm not sure it would be a good idea...

I do not want to mislead isochronous application developers into
believing that the isochronous API is just another form of read() and
write(). Isochrony is a fundamentally different mode of operation, so
I really want to put developers in the right frame of mind. A blocking
write() API would sweep important issues like packetization,
concurrency, and buffer underflow under the carpet. I'd rather force
developers to deal with these things explicitly...

The majority of 1394 applications I am aware of work best in a
"streaming" manner. e.g. it doesn't make sense to write DV or MPEG-2
data with a blocking API, since you have to track the cycle counter
for packetization, and also you really want transmission to be
concurrent with the source you are reading data from.

If you are just trying to send a fixed amount of bulk data, then yes,
a blocking write() API would be simpler. I am just not sure that
enough applications would benefit from this to justify implementing
it... (it may turn out that the uncompressed digital camera protocol
requires something like this, so I'd probably implement it in that
case).

I definitely see the need for a version of iso_stop() that flushes the
buffer, so I would do that anyway...

> ... Which will be forever, since its an infinite supply of data. So
> I shouldn't have to worry about how to "wrap it up".

Right, OK that simplifies things :)

Regards,
Dan



