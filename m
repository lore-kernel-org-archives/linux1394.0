Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030302202712.A2204@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
	 <20030302181625.B2019@morpheus>
	 <1046651483.10533.16.camel@insanity.tek.net>
	 <20030302202712.A2204@morpheus>
Message-Id: <1046788175.10883.2.camel@dvd.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 06:33:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-03-02 at 20:27, Dan Maas wrote:
> * Bob Ham (rah@bash.sh) wrote:
> > It's my intention to write a jack driver, btw.  And on the subject
> > of an alsa driver, I'm assuming libiec61883 will be a user-space
> > library; how would a kernel-space alsa driver go about using it?
> 
> The ALSA driver won't be in kernel-space, it has to be a user-space
> library. I'm not sure if ALSA actually supports user-space drivers
> though, we may need to talk to them about it.

It might be possible to create an ALSA loopback driver much like the
Video4Linux vloopback driver. A loopback driver exposes a user space
provider interface (with mmap too). 





