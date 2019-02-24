Date: Sun, 24 Feb 2019 23:55:52 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: Content of buffer for receive_multichannel ctx in userspace
Message-ID: <20190224145552.GA11178@workstation>
References: <20190205131400.GA25766@workstation>
 <cff73d28-956b-a5ca-10f2-4b97a7d40735@ladisch.de>
 <alpine.DEB.2.21.1902111017450.3243@laptop>
 <3aff700b-0097-184b-dd0a-434d9504a13f@ladisch.de>
 <20190222090351.GA23280@workstation>
MIME-Version: 1.0
In-Reply-To: <20190222090351.GA23280@workstation>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: stefanr@s5r6.in-berlin.de, linux1394-devel@lists.sourceforge.net

Hi Clemens,

I realized that my code indicates wrong offset to queue packets...

On Fri, Feb 22, 2019 at 06:03:51PM +0900, Takashi Sakamoto wrote:
> However, the script for multichannel mode doesn't work expectedly. In
> my plan, packets in chunks are processed by way below:
> 
> A chance for I/O:
> 
>       chunks
>    +----------+
>  0 | <-pkt0-- | -> queueing
>    +----------+
>  1 | pkt1> | <| -> queueing
>    +----------+
>  2 | > | <pkt2| (left as is)
>    +----------+ <-completed
>  3 |          |
>    +----------+
>  4 |          |
>    +----------+
>  5 |          |
>    +----------+
>  6 |          |
>    +----------+
> 
> Next chance for I/O:
> 
>       chunks
>    +----------+
>  0 |          |
>    +----------+
>  1 |          |
>    +----------+
>  2 | > | <pkt2| -> queueing
>    +----------+
>  3 | ---> | <-| -> queueing
>    +----------+
>  4 | pkt3-> |<| -> queueing
>    +----------+
>  5 | --pkt4-- | -> queueing
>    +----------+
>  6 | > | <pkt5| (left as is)
>    +----------+ <-completed
> 
> However, as long as I tried, I see change of content in chunk 2 between the
> two I/O chances.
> 
> In UAPI of firewire-cdev, I can see:
> 
> "A packet near the end of a buffer chunk will typically spill over into the
> next queued buffer chunk.  It is the responsibility of the client to check
> for this condition, assemble a broken-up packet from its parts, and not to
> re-queue any buffer chunks in which as yet unread packet parts reside."
> 
> Although I understand it OK to left unprocessed chunk for next chance of I/O,
> it actually looks against the above.
> 
> I should copy the content of last chunk for each I/O operation, or
> suspect any program mistake?
> 
> Furthermore, the timing of release for I/O polling block depends on the size
> of mapped page frame. In the worst case, the application can receive one
> I/O chance only. I can see this situation in committed sample script...
> 
> On Mon, Feb 11, 2019 at 08:47:40AM +0100, Clemens Ladisch wrote:
> > Takashi Sakamoto wrote:
> > > By the way, do you know any userspace application as examples of
> > > multichannel (buffer-fill) mode?
> > 
> > I am not aware of any; it looks you are the first.
> 
> Mmm, it's a tough work...

This patch fixes my issue and things work well as I expected.

diff --git a/src/fw_iso_ctx.c b/src/fw_iso_ctx.c
index f15fac0..3ec98dc 100644
--- a/src/fw_iso_ctx.c
+++ b/src/fw_iso_ctx.c
@@ -330,8 +330,10 @@ static int fw_iso_ctx_queue_chunks(HinawaFwIsoCtxPrivate *priv)
 
                        length = d->control & 0x0000ffff;
                        if (offset + length >
-                               priv->bytes_per_chunk * priv->chunks_per_buffer)
+                               priv->bytes_per_chunk * priv->chunks_per_buffer) {
+                               offset = 0;
                                break;
+                       }
 
                        if ((priv->accumulated_chunk_count + i) %
                                                priv->chunks_per_irq == 0)
@@ -355,10 +357,7 @@ static int fw_iso_ctx_queue_chunks(HinawaFwIsoCtxPrivate *priv)
                                return err;
                }
 
-               if (i != priv->registered_chunk_count)
-                       priv->curr_offset = offset;
-               else
-                       priv->curr_offset = 0;
+               priv->curr_offset = offset;
        }
 
        // Overflow at one half of uint32.

I've pushed renewed branch:
https://github.com/takaswie/libhinawa/tree/topic/iso-ctx-rx

And two sample scripts are now available to dump content of received
isochronous packets:

 * samples/iso-rx-single.py
 * samples/iso-rx-multiple.py

Like:
...
 1 3051: 005040a0
     0: 020300bc
     1: 9002e600
     2: 40ff3880
     3: 4000aeae
     4: 80000000
     ...
 1 3052: 005040a0
     0: 020300c2
     1: 9002ffff
     2: 40ff13c5
     3: 4000feab
     4: 80000000
     ...


By the way, I have a question about IT context to handle packets for
multiple isochronous channels. In 1394 OHCI specification, the context
is not tight coupled to the channels, thus it seems to be possible.

On the other hand, current implementation of firewire-ohci driver and
UAPI don't allow it[1].

If the feature is available by kernel API, it's a great help for ALSA
dice driver. As you know, DICE interface and ASICs can handle maximum
two isochronous streams for aggregated PCM data streams. At present,
this is not supported. If it's available as well as rx-multichannel,
we can achieve better implementation for aggregated streams.

However, Linux firewire subsystem is not so new one and I guess you have
some discussions for it, especially I concern about the reason what it
is without multichannel IT. Some pointer to information about your
discussions will help me.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/tree/drivers/firewire/ohci.c?id=04e36857d6747e4525e68c4292c081b795b48366#n3257


Thanks

Takashi Sakamoto



