From: Ben Collins <bcollins@debian.org>
Subject: Re: PATCH: gasp-666
Message-ID: <20021116162136.GI522@phunnypharm.org>
References: <1037324300.2506.3470.camel@stevek> <20021116050814.GD522@phunnypharm.org> <3DD61A2C.90305@ict.tuwien.ac.at> <20021116154552.GG522@phunnypharm.org>
Mime-Version: 1.0
In-Reply-To: <20021116154552.GG522@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 16 08:23:02 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

> Ok, if channel_hi is the first 32 bits of a 64bit word, and it's
> big-endian, don't we have to treat it as a big-endian bitfield and do
> something like:
> 
> 	host->csr.channels_available_hi = cpu_to_be32(0xefffffff);
> 
> Setting hi to 0xfffffffe is definitely a non-portable way of placing a
> big-endian word on a little endian machine.

I just checked the code in more detail, and everywhere in csr.c, it
expects channels_available_hi to be in cpu byteorder. So the correct
thing is to set it to 0xefffffff, not 0xfffffffe which is what was in
the patch.

Man, this patch is looking pretty crappy on the endian-side.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



