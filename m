Message-ID: <3E010C23.3030003@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: raw1394.h issues
References: <20021216014950.A28799@morpheus> <20021216022600.A28893@morpheus>
In-Reply-To: <20021216022600.A28893@morpheus>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 18 16:02:05 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

Dan Maas wrote:
> I am running into trouble with struct arm_request and struct
> arm_response, because they are part of BOTH the API between raw1394
> and libraw, AND libraw's external API. I do not think this is a good
> idea.

Maybe you are right. I already ran in that problem. That is the reason, 
why these definitions are commented out in kernel-raw1394.h in 
libraw1394. I never thought about renaming that structures in raw1394.h 
(of libraw1394); I just copied to make them also available to userspace. 
So renaming (as you intend) might be a good idea. The disadvantage is, 
that they are the same and it could be desturbing, that the same thing 
has different names. And maybe some more type casts would be necessary 
in libraw1394 (I am not sure - have not yet looked at the code).

in another mail:
 > Sorry - one more issue - the address range mapping code in libraw1394
 > introduces some namespace pollution. e.g. struct arm_request, byte_t,
 > etc... May I change these around so that everything exported from
 > libraw1394 exists entirely within the raw1394_ namespace?

OK. Since arm_request etc. is kind of exported and not just local, I 
think, that is a good idea. But byte_t is no namespace pollution. We use 
that kind of types (quadlet_t, octlet_t, etc.) widely within the 
linux1394 sources. They are defined in ieee1394_types.h and therefore it 
is reasonable to use them.

 > Second, which fixed-width data types should be used in raw1394.h?
 > Currently I see three different sets of types, e.g. __u32, u32, and
 > u_int32_t. Surely we should use only one set of these types? (I
 > believe the answer is to use the __u32 form, as per the comment in
 > linux/include/asm/types.h...)

For everything, which is part of the kernel, we definitely should use 
the kernel conventions (and that seems to be the __u32 form).
However for the library libraw1394, I would prefer ANSI C version 
uint32_t. That integer types are defined in ANSI C 99 and I think, it 
would be fine to use that standardized types (include <stdint.h>).

 > Finally, assuming we remove the parts of raw1394.h that are not
 > visible to user-space, should we move raw1394.h to
 > linux/include/linux?

That makes sense. There is only one big disadvantage I see. Now it is 
very easy to use developments versions of linux1394 by just replacing 
/usr/src/linux/drivers/ieee1394 with what you checkout from svn. I the 
files are spread over several directories within the kernel source tree, 
it is much more complicated to maintain this (just doing "svn up" in 
/usr/src/linux/drivers/ieee1394 would not be enough then).

Manfred




