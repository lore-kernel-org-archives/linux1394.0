Subject: Re: csr1212 status
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20030620001544.GM542@hopper.phunnypharm.org>
References: <20030618041934.GM542@hopper.phunnypharm.org>
	 <1055961041.6044.7069.camel@stevek>
	 <20030619025352.GZ542@hopper.phunnypharm.org>
	 <1055997099.1363.110.camel@dell>
	 <20030619122925.GA542@hopper.phunnypharm.org>
	 <1056041774.6045.7118.camel@stevek>
	 <20030619155611.GE542@hopper.phunnypharm.org>
	 <1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
	 <20030620001544.GM542@hopper.phunnypharm.org>
Message-Id: <1056076656.1363.170.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 19 19:46:26 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-06-19 at 17:15, Ben Collins wrote:
> > The bus_read() callback is used during parsing when the parser needs
> > help from the bus code to read data outside the ConfigROM space.  The
> > parser assumes that the bus code has read in the full 1K Config ROM
> > space and pointed to by the csr_image parameter, but it does not assume
> > that the bus code has read any Config ROM data outside that 1K region. 
> > The bus_read() callback uses the EUI because the node id isn't passed to
> > any part of csr1212 (maybe should consider changing that for parsing).
> 
> Isn't this going to cause us to do a lot of reading in nodemgr? I was
> hoping that the parser would be incremental like the nodemgr is now.
> Where it reads the bus info block, the root directory, and then does
> reads for things after that, parsing as it goes.

I am aware of the comment in nodemgr about some nodes not supporting 64
byte read requests, but I don't know the history of it.  I have noticed,
however, that nodemgr does not look for, nor honor the max_rom field in
the bus info block (it was added in 1394a).  The max_rom field is used
to inform other nodes the maximum data read sizes the node allows when
reading the Config ROM space (the max specified enumeration is a 1K
read).  Another thing to note is that the current Linux 1394 csr code
that handles read requests of the Config ROM doesn't even properly
handle 64 byte reads.  It makes me wonder if the comment in nodemgr is
actually the result of trying to read the Config ROM of another Linux
box.

I need to double check this, but I believe that all read requests to the
Config ROM space are supposed to always succeed after a certain
condition (some power-up condition I think).  For nodes that work
properly (and assuming my memory is correct), the entire Config ROM
space could be read in 2 read requests:  one for the bus info block and
one for the rest of the Config ROM space if the max_rec field indicates
1K reads are supported. Any space not used in the Config ROM space is
supposed to return 0's.

> 
> Remember that csr1212's bus info block may not tell us the size of the
> entire csr. It can give the len/csum for just the header.
> 
> Making nodemgr read an entire 1k block for all nodes means 256 reads per
> device. Multiply that by 62 devices, and you get a shitload of bus
> activity on bus resets (as if we don't have enough already).

Since, I don't know the history of why nodemgr only does quadlet reads,
I think it would be interesting to patch up csr.c to not return
RCODE_ADDRESS_ERROR for reads beyond the Config ROM and still inside the
Config ROM space.  My suggestion would be to honor the max_rom field and
fall back to 64 byte or quadlet reads if larger reads fail on broken
nodes.

> 
> Could the parser be redesigned so that the bus_read() call back takes an
> address for the csr space? If the 1k csr block is already read (which
> may be the case for things other than nodemgr), then the callback will
> just return quads from a pre-read buffer.

I suppose that the parse function could be broken up where the code that
actually converts a chunk of bytes to a keyval is in a separate
function.  The nodemgr would then become responsible for building the
keyval tree however, since it will be in control of when and what to
read from the bus.

There's some critical details that I need to double check in the morning
and make sure I'm interpreting the standard properly.  An incremental
parser may end up being the only reasonable way to go.





