From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030620001544.GM542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org> <1055961041.6044.7069.camel@stevek> <20030619025352.GZ542@hopper.phunnypharm.org> <1055997099.1363.110.camel@dell> <20030619122925.GA542@hopper.phunnypharm.org> <1056041774.6045.7118.camel@stevek> <20030619155611.GE542@hopper.phunnypharm.org> <1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1056070958.9714.7169.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 18:26:14 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

> The bus_read() callback is used during parsing when the parser needs
> help from the bus code to read data outside the ConfigROM space.  The
> parser assumes that the bus code has read in the full 1K Config ROM
> space and pointed to by the csr_image parameter, but it does not assume
> that the bus code has read any Config ROM data outside that 1K region. 
> The bus_read() callback uses the EUI because the node id isn't passed to
> any part of csr1212 (maybe should consider changing that for parsing).

Isn't this going to cause us to do a lot of reading in nodemgr? I was
hoping that the parser would be incremental like the nodemgr is now.
Where it reads the bus info block, the root directory, and then does
reads for things after that, parsing as it goes.

Remember that csr1212's bus info block may not tell us the size of the
entire csr. It can give the len/csum for just the header.

Making nodemgr read an entire 1k block for all nodes means 256 reads per
device. Multiply that by 62 devices, and you get a shitload of bus
activity on bus resets (as if we don't have enough already).

Could the parser be redesigned so that the bus_read() call back takes an
address for the csr space? If the 1k csr block is already read (which
may be the case for things other than nodemgr), then the callback will
just return quads from a pre-read buffer.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



