From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: rawiso 2.4 backport / ioctl stuff
Message-ID: <20030311183111.F6441@morpheus>
References: <1046802721.8603.81.camel@insanity.tek.net> <20030304141059.A6407@morpheus> <1046816608.8609.157.camel@insanity.tek.net> <20030305001830.A7323@morpheus> <1047399839.10181.204.camel@insanity.tek.net> <"from <20030311120226.A5821@morpheus> <20030311124728.A5981@morpheus> <1047416917.10173.300.camel@insanity.tek.net> <20030311180923.C6441@morpheus>
Mime-Version: 1.0
In-Reply-To: <20030311180923.C6441@morpheus>; from dmaas@maasdigital.com on Tue, Mar 11, 2003 at 06:09:23PM -0500
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar 11 15:32:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bob Ham <rah@bash.sh>
Cc: Linux 1394 Mailing List <linux1394-devel@lists.sourceforge.net>

* Dan Maas (dmaas@maasdigital.com) wrote:
> [ in a receiver there... ]
> is no way to predict the incoming distribution, except to say that
> over a long period of time (many tens of packets), the transmission
> rate will average out to the audio sampling rate divided by 8000.

I should add one minor detail - even the long-term average rate may
not exactly equal the sampling rate / 8000. This is because the audio
transmitter may be using a different clock than the 1394 bus (which is
definitely the case if the transmitter does not happen to also be the
isochronous cycle master). So, a 44.1KHz transmitter may send a
distribution of samples that averages out to 5.5125, plus or minus a
small amount of error due to clock mismatches. 

e.g. I have a "48KHz" DV deck that actually records audio at 48002 Hz,
if you use the video frames as your reference timebase...

Regards,
Dan



