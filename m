From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: gasp-666
Message-ID: <20021118184157.GB12408@phunnypharm.org>
References: <1037324300.2506.3470.camel@stevek> <20021116050814.GD522@phunnypharm.org> <3DD61A2C.90305@ict.tuwien.ac.at> <20021116154552.GG522@phunnypharm.org> <20021116162136.GI522@phunnypharm.org> <1037640437.5306.14.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1037640437.5306.14.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov 18 10:44:03 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Manfred Weihs <weihs@ict.tuwien.ac.at>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, Nov 18, 2002 at 09:27:17AM -0800, Steve Kinneberg wrote:
> On Sat, 2002-11-16 at 08:21, Ben Collins wrote:
> > > Ok, if channel_hi is the first 32 bits of a 64bit word, and it's
> > > big-endian, don't we have to treat it as a big-endian bitfield and do
> > > something like:
> > > 
> > > 	host->csr.channels_available_hi = cpu_to_be32(0xefffffff);
> > > 
> > > Setting hi to 0xfffffffe is definitely a non-portable way of placing a
> > > big-endian word on a little endian machine.
> > 
> > I just checked the code in more detail, and everywhere in csr.c, it
> > expects channels_available_hi to be in cpu byteorder. So the correct
> > thing is to set it to 0xefffffff, not 0xfffffffe which is what was in
> > the patch.
> 
> According to IEEE 1394a-2000, section 8.3.2.3.8, there is a table that
> sets the initial value of channels_available_hi to 0xfffffffe.  So I
> believe that setting the value to 0xfffffffe is correct.  One thing to
> keep in mind is that bit 0 in the spec. is not bit 0 in C and bit 31 is
> the one to be cleared.  However, I will concede that I need to look over
> the handling of endianness for my changes in the lock_regs() and
> lock64_regs().

Damnit. I just read the sections and it seems that their bit 0 == my bit
31. I looked at some example source code (don't ask) and it's true. Bit
0 == channel 31 and bit 31 == channel 0.

They do things like

	shift = channelNo % 31;

	cmp = 0x80000000 >> shift;

Then they use cmp for what to set in addrHi or addrLo. You may want to
consider this for your rework. Store this value local and keep the
cpu_to_be32() and be32_to_cpu() that gets used when the value is
set/read from the bus.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



