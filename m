Message-ID: <465E0795.70208@raytheon.com>
Date: Wed, 30 May 2007 16:24:05 -0700
From: Robert Crocombe <rwcrocombe@raytheon.com>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: combine bitfield in userspace ABI
References: <tkrat.357cade7c52747f0@s5r6.in-berlin.de>	<20070530201830.GE4641@redhat.com>	<tkrat.06ec8e9c68a20db6@s5r6.in-berlin.de>
	<465DFE4A.3080508@s5r6.in-berlin.de>
In-Reply-To: <465DFE4A.3080508@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

Stefan Richter wrote:
> One question remains:  Are compilers free to choose where to put the
> necessary padding byte?  If yes, we need to insert an explicit __u8
> reserved; before or after the five __u8 members.

Why does it matter whether padding is before or after in this case?

The spec seems to indicate that either is permissible in general, but I'd 
guess that since what needs alignment is the __u32 'header' and not 
'header_length', there's only one way to go and the padding would have to be 
between 'header_length' and 'header' (it would be weird to pad before 
'interrupt' to align 'header').

 From C draft standard for C99, 6.7.2.1:

11. Each non-bitfield member of a structure or union object is aligned in an 
implementation-defined manner appropriate to its type.

12. Within a structure object, the non-bit-field members and the units in 
which bit-fields reside have addresses that increase in the order in which 
they are declared.  A pointer to a structure object, suitably converted, 
points to its initial member (or if that member is a bit-field, then to the 
unit in which it resides), and vice versa.  There may be unnamed padding 
within a structure object, but not at its beginning.

13. To do with unions.

14. There may be unnamed padding at the end of a structure or union.

-- 
Robert Crocombe





