Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030304095731.C5788@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
	 <20030302181625.B2019@morpheus>
	 <1046651483.10533.16.camel@insanity.tek.net>
	 <20030302202712.A2204@morpheus> <1046788175.10883.2.camel@dvd.dennedy.org>
	 <20030304095731.C5788@morpheus>
Message-Id: <1046790420.11056.5.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 07:29:37 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Tue, 2003-03-04 at 09:57, Dan Maas wrote:
> * Dan Dennedy (dan@dennedy.org) wrote:
> > It might be possible to create an ALSA loopback driver much like the
> > Video4Linux vloopback driver. A loopback driver exposes a user space
> > provider interface (with mmap too). 
> 
> Not to put too fine a point on this, but AMDTP belongs in user-space,
> period, end of story. If ALSA doesn't support user-space drivers, then
> we need to fix ALSA :).

I think you missed the concept of the loopback driver. A loopback driver
is generic, so it is the user space fix to ALSA that I am proposing. Are
you familiar with vloopback? I use this driver along with libdc1394 to
make a 1394 Digital Camera appear to be a V4L device.






