From: Dan Maas <dmaas@maasdigital.com>
Subject: rawiso status
Message-ID: <20021106232307.B6836@morpheus>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov  6 20:24:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all - I'm nearly finished with my initial rawiso work. The kernel
side has been merged, and I'll merge the libraw side shortly.

I took Manfred Weihs' suggestion to notify libraw of isochronous
activity using a queued read() event rather than a special poll()
flag. This works well and is more consistent with the rest of raw1394.

As far as "streaming" applications are concerned (DV,MPEG,AMDTP,etc),
rawiso is now complete.

What remains are the more specialized applications that Kurt Konolige
and Travis Griggs have brought up...

I thought multichannel reception would be easy to implement, but it
turns out to be difficult due to a stupid limitation of OHCI
(multichannel reception doesn't work in packet-per-buffer mode). This
means I'd have to make up an entirely new API just for multichannel
reception... I am inclined not to do this right now, due to the work
required and the fact that you can still receive up to 3 or possibly 4
channels at once using separate contexts. (or just add another PCI
card)

The other issues are single-buffer reception and transmission
(e.g. for digital camera applications). I'll take a look at this once
the streaming API has settled down. Single-buffer operations will have
their own, separate API. (raw1394_batch_iso or something like that)

Regards,
Dan



