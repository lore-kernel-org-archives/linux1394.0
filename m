Message-ID: <3DD61A2C.90305@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: PATCH: gasp-666
References: <1037324300.2506.3470.camel@stevek> <20021116050814.GD522@phunnypharm.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 16 02:15:01 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Steve Kinneberg <kinnebergsteve@acmsystems.com>, Linux1394dev <linux1394-devel@lists.sourceforge.net>

Ben Collins wrote:
> I admit I am just glancing at this from a bitfield perspective, and not
> looking at it as channel allocation, but it seems that channels 0-31 are
> in lo, and 32-63 are in hi. Is that right?

No!

IEEE 1394-1994 says:
<quote>
Bits allocated in the channels_available_hi field of this register shall 
start at bit zero (channel number zero), and additional channel numbers 
shall be represented in a monotonically increasing sequence of bit 
numbers up to a maximum of bit 31 (channel number 31). Bits allocated in 
the channels_available_lo field of this register shall start at bit zero 
(channel number 32), and additional channel numbers shall be represented 
in a monotonically increasing sequence of bit numbers up to a maximum of 
bit 31 (channel number 63).
</quote>

You can think of the channels_available register as a 64 bit register. 
But since in 1394 "everything" is big endian, bit 0 is the _most_ 
significant bit, and therefore it is in the hi register. And bit 0 
corresponds to channel 0, bit 1 corresponds to channel 1 a.s.o.

Manfred




