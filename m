From: Ben Collins <bcollins@debian.org>
Subject: Re: video1394 driver problems with DCAM camera (Basler)
Message-ID: <20021223153504.GT504@hopper.phunnypharm.org>
References: <006e01c2aa72$17344390$1f00a8c0@FujitsuLaptop> <1040648119.1164.6.camel@hobbes.tele.ucl.ac.be> <20021223150023.GS504@hopper.phunnypharm.org> <1040663100.1163.60.camel@hobbes.tele.ucl.ac.be>
Mime-Version: 1.0
In-Reply-To: <1040663100.1163.60.camel@hobbes.tele.ucl.ac.be>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec 23 07:37:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Damien Douxchamps <d.douxchamps@tele.ucl.ac.be>
Cc: Rishi Viner <rishiviner@pavement.com.au>, linux1394-devel@lists.sourceforge.net, David Ergo <ergo@tele.ucl.ac.be>

On Mon, Dec 23, 2002 at 06:05:01PM +0100, Damien Douxchamps wrote:
> Hi Ben, all,
> 
> We have several computers here, and all computers with more than 1GB or
> more have more than erratic results: no image, system lockup,...
> 
> If I add the parameter 'mem=896M' at the kernel boot, everything is
> fine. If I recompile the kernel without hi memory support, everything is
> fine again.
> 
> There was a thread about this initiated by David Ergo some time ago on
> libdc1394-devel, and the conclusion, IIRC, was that video1394 was using
> old-style DMA while a new PCI API is now available. I don't know much
> about these kernel innards stuff so I can't help much more...

Sounds like a good reason to convert it to the PCI DMA routines like
dv1394 and the rest of the stack uses.

If I had a camera, I'd do the conversion myself.

Rishi, can you test the mem=896M to see if it fixes your problem?

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



