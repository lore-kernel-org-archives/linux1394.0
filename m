Subject: Re: rawiso 2.4 backport / ioctl stuff
From: Bob Ham <rah@bash.sh>
In-Reply-To: <20030302181625.B2019@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se>
	 <20030302181625.B2019@morpheus>
Message-Id: <1046651483.10533.16.camel@insanity.tek.net>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar  2 16:33:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

On Sun, 2003-03-02 at 23:16, Dan Maas wrote:

> - AMDTP protocol handling (possibly with an ALSA or JACK plug-in)

It's my intention to write a jack driver, btw.  And on the subject of an
alsa driver, I'm assuming libiec61883 will be a user-space library; how
would a kernel-space alsa driver go about using it?


> Both you and Travis Griggs have pointed
> out that the current callback-based approach is less than ideal
> (because you can't access the DMA buffer outside the callback).

Just out of interest, what does the DMA buffer contain?  Ie, why would
you need to access it?

Bob

-- 
Bob Ham <rah@bash.sh>




