From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: video1394 driver problems with DCAM camera (Basler)
Message-ID: <20021223153519.A12571@morpheus>
References: <006e01c2aa72$17344390$1f00a8c0@FujitsuLaptop> <1040648119.1164.6.camel@hobbes.tele.ucl.ac.be> <20021223150023.GS504@hopper.phunnypharm.org> <1040663100.1163.60.camel@hobbes.tele.ucl.ac.be>
Mime-Version: 1.0
In-Reply-To: <1040663100.1163.60.camel@hobbes.tele.ucl.ac.be>; from d.douxchamps@tele.ucl.ac.be on Mon, Dec 23, 2002 at 06:05:01PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 12:36:13 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: Ben Collins <bcollins@debian.org>, Rishi Viner <rishiviner@pavement.com.au>, linux1394-devel@lists.sourceforge.net, David Ergo <ergo@tele.ucl.ac.be>

* Damien Douxchamps (d.douxchamps@tele.ucl.ac.be) wrote:
> There was a thread about this initiated by David Ergo some time ago
> on libdc1394-devel, and the conclusion, IIRC, was that video1394 was
> using old-style DMA while a new PCI API is now available. I don't
> know much about these kernel innards stuff so I can't help much
> more...

Right, video1394 uses the old-style "virt_to_bus" DMA API, which is
not as portable as the pci_dma_ API (it doesn't work on x86 HIGHMEM
configurations, and on certain other architectures). Someone familiar
with the code could probably update it fairly easily.

On the other hand, I would really like to see isochronous applications
switch from the old device-specific dv1394/video1394 interfaces to the
new generic raw1394 interface... Right now it is good enough to
replace dv1394 (and amdtp I think), and very shortly I hope to add
whatever remaining functionality is necessary for video1394 users to
switch over.

Regards,
Dan



