From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: gasp-666
Message-ID: <20021116154552.GG522@phunnypharm.org>
References: <1037324300.2506.3470.camel@stevek> <20021116050814.GD522@phunnypharm.org> <3DD61A2C.90305@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3DD61A2C.90305@ict.tuwien.ac.at>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 16 07:47:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Sat, Nov 16, 2002 at 11:13:00AM +0100, Manfred Weihs wrote:
> Ben Collins wrote:
> >I admit I am just glancing at this from a bitfield perspective, and not
> >looking at it as channel allocation, but it seems that channels 0-31 are
> >in lo, and 32-63 are in hi. Is that right?
> 
> No!
> 
> IEEE 1394-1994 says:
> <quote>
> Bits allocated in the channels_available_hi field of this register shall 
> start at bit zero (channel number zero), and additional channel numbers 
> shall be represented in a monotonically increasing sequence of bit 
> numbers up to a maximum of bit 31 (channel number 31). Bits allocated in 
> the channels_available_lo field of this register shall start at bit zero 
> (channel number 32), and additional channel numbers shall be represented 
> in a monotonically increasing sequence of bit numbers up to a maximum of 
> bit 31 (channel number 63).
> </quote>
> 
> You can think of the channels_available register as a 64 bit register. 
> But since in 1394 "everything" is big endian, bit 0 is the _most_ 
> significant bit, and therefore it is in the hi register. And bit 0 
> corresponds to channel 0, bit 1 corresponds to channel 1 a.s.o.

Ok, if channel_hi is the first 32 bits of a 64bit word, and it's
big-endian, don't we have to treat it as a big-endian bitfield and do
something like:

	host->csr.channels_available_hi = cpu_to_be32(0xefffffff);

Setting hi to 0xfffffffe is definitely a non-portable way of placing a
big-endian word on a little endian machine.


-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



