From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030620052556.GB948@phunnypharm.org>
References: <1055961041.6044.7069.camel@stevek> <20030619025352.GZ542@hopper.phunnypharm.org> <1055997099.1363.110.camel@dell> <20030619122925.GA542@hopper.phunnypharm.org> <1056041774.6045.7118.camel@stevek> <20030619155611.GE542@hopper.phunnypharm.org> <1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek> <20030620001544.GM542@hopper.phunnypharm.org> <1056076656.1363.170.camel@dell>
Mime-Version: 1.0
In-Reply-To: <1056076656.1363.170.camel@dell>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 23:39:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kberg@pobox.com>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Jun 19, 2003 at 07:37:37PM -0700, Steve Kinneberg wrote:
> On Thu, 2003-06-19 at 17:15, Ben Collins wrote:
> > > The bus_read() callback is used during parsing when the parser needs
> > > help from the bus code to read data outside the ConfigROM space.  The
> > > parser assumes that the bus code has read in the full 1K Config ROM
> > > space and pointed to by the csr_image parameter, but it does not assume
> > > that the bus code has read any Config ROM data outside that 1K region. 
> > > The bus_read() callback uses the EUI because the node id isn't passed to
> > > any part of csr1212 (maybe should consider changing that for parsing).
> > 
> > Isn't this going to cause us to do a lot of reading in nodemgr? I was
> > hoping that the parser would be incremental like the nodemgr is now.
> > Where it reads the bus info block, the root directory, and then does
> > reads for things after that, parsing as it goes.
> 
> I am aware of the comment in nodemgr about some nodes not supporting 64
> byte read requests, but I don't know the history of it.  I have noticed,
> however, that nodemgr does not look for, nor honor the max_rom field in
> the bus info block (it was added in 1394a).  The max_rom field is used
> to inform other nodes the maximum data read sizes the node allows when
> reading the Config ROM space (the max specified enumeration is a 1K
> read).  Another thing to note is that the current Linux 1394 csr code
> that handles read requests of the Config ROM doesn't even properly
> handle 64 byte reads.  It makes me wonder if the comment in nodemgr is
> actually the result of trying to read the Config ROM of another Linux
> box.

When I was dealing with the same code, I could not get _any_ nodes to
respond to 64byte reads. CSR1212 says that all compliant bus's must
support 64byte reads on 64byte boundaries, but that doesn't seem to be
the case for ieee1394.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



