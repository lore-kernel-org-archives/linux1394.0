From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030302202712.A2204@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se> <20030302181625.B2019@morpheus> <1046651483.10533.16.camel@insanity.tek.net>
Mime-Version: 1.0
In-Reply-To: <1046651483.10533.16.camel@insanity.tek.net>; from rah@bash.sh on Mon, Mar 03, 2003 at 12:31:24AM +0000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 17:33:46 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Bob Ham (rah@bash.sh) wrote:
> It's my intention to write a jack driver, btw.  And on the subject
> of an alsa driver, I'm assuming libiec61883 will be a user-space
> library; how would a kernel-space alsa driver go about using it?

The ALSA driver won't be in kernel-space, it has to be a user-space
library. I'm not sure if ALSA actually supports user-space drivers
though, we may need to talk to them about it.

> Just out of interest, what does the DMA buffer contain?  Ie, why would
> you need to access it?

The DMA buffer contains the packetized audio samples. Direct access
allows you to avoid an extra copy of the samples.

Regards,
Dan



