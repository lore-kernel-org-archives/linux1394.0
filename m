From: Ben Collins <bcollins@debian.org>
Subject: Re: Prepare for the worst...API breakage coming
Message-ID: <20030209022338.GE2522@phunnypharm.org>
References: <20030208074152.GC704@phunnypharm.org> <1044723976.769.25.camel@kino.dennedy.org> <20030208193638.A26189@morpheus> <20030208210406.6d565957.billfink@mindspring.com>
Mime-Version: 1.0
In-Reply-To: <20030208210406.6d565957.billfink@mindspring.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Feb  8 18:25:04 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Bill Fink <billfink@mindspring.com>
Cc: Dan Maas <dmaas@maasdigital.com>, dan@dennedy.org, linux1394-devel@lists.sourceforge.net

> This just treats /dev/ieee1394/dv/host0/NTSC/in as a file.  I can
> now finally watch a live rawdv stream (TV or pre-recorded VHS tape
> via a VCR and a Sony converter box that feeds the FireWire connection
> to my dual 500 MHz G4) with a decent frame rate that gives nice smooth
> video (the rawdv audio isn't supported yet but hopefully the xine
> developers will add the necessary audio decoder soon).
> 
> It would be really bad if this were to break because of upgrading
> to a new kernel, although I admit I don't know much about the internals
> of dv1394, so I don't know if the API changes being made would actually
> have any effect on the xine application.

If you aren't calling any ioctl's on the dv1394 device, you aren't
affected.

Good news about xine integration though!

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



