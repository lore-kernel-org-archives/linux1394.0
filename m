From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030304095731.C5788@morpheus>
References: <OF37F3E482.3CBE9A59-ONC1256CDD.007061BA@guardianit.se> <20030302181625.B2019@morpheus> <1046651483.10533.16.camel@insanity.tek.net> <20030302202712.A2204@morpheus> <1046788175.10883.2.camel@dvd.dennedy.org>
Mime-Version: 1.0
In-Reply-To: <1046788175.10883.2.camel@dvd.dennedy.org>; from dan@dennedy.org on Tue, Mar 04, 2003 at 09:29:35AM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 07:26:27 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Bob Ham <rah@bash.sh>, Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Dan Dennedy (dan@dennedy.org) wrote:
> It might be possible to create an ALSA loopback driver much like the
> Video4Linux vloopback driver. A loopback driver exposes a user space
> provider interface (with mmap too). 

Not to put too fine a point on this, but AMDTP belongs in user-space,
period, end of story. If ALSA doesn't support user-space drivers, then
we need to fix ALSA :).

Remember, AMDTP won't just include packetization, it also needs
plug/connection management stuff. (DV needs this too, dv1394 just
takes convenient advantage of the fact that most DV hardware doesn't
really care if you ignore CMP...)

Regards,
Dan



