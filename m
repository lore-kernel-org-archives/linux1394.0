From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: raw1394.h issues
Message-ID: <20021219183721.A5019@morpheus>
References: <20021216014950.A28799@morpheus> <20021216022600.A28893@morpheus> <3E010C23.3030003@ict.tuwien.ac.at>
Mime-Version: 1.0
In-Reply-To: <3E010C23.3030003@ict.tuwien.ac.at>; from weihs@ict.tuwien.ac.at on Thu, Dec 19, 2002 at 01:00:35AM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec 19 15:38:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: linux1394-devel@lists.sourceforge.net

* Manfred Weihs (weihs@ict.tuwien.ac.at) wrote:
> libraw1394. I never thought about renaming that structures in raw1394.h 
> (of libraw1394); I just copied to make them also available to userspace. 
> So renaming (as you intend) might be a good idea. The disadvantage is, 
> that they are the same and it could be desturbing, that the same thing 
> has different names. And maybe some more type casts would be necessary 
> in libraw1394 (I am not sure - have not yet looked at the code).

Right... IMHO it is important to recognize that there are two APIs
here: kernel<->libraw, and libraw<->applications. The two APIs have
very different forms, and can be versioned separately. If some
structures are shared, that is OK, but libraw should explicitly
translate between the kernel and libraw structures, so we aren't
surprised with API breakage when one of them changes.

(it is for this reason that I did not use any structures in the rawiso
API, only simple functions... This may not be possible for arm, but
you might want to consider it).

> OK. Since arm_request etc. is kind of exported and not just local, I 
> think, that is a good idea. But byte_t is no namespace pollution. We use 
> that kind of types (quadlet_t, octlet_t, etc.) widely within the 
> linux1394 sources. They are defined in ieee1394_types.h and therefore it 
> is reasonable to use them.

Yes, I see that quadlet_t was already being used in raw1394... I'm not
adamant about this - raw1394 never had an airtight namespace
anyway. Though changing arm_request to raw1394_arm_request
automatically solves our first problem :)

> For everything, which is part of the kernel, we definitely should use 
> the kernel conventions (and that seems to be the __u32 form).
> However for the library libraw1394, I would prefer ANSI C version 
> uint32_t. That integer types are defined in ANSI C 99 and I think, it 
> would be fine to use that standardized types (include <stdint.h>).

OK, fine with me. ieee1394/raw1394.h is kernel API so it should use
__u32. libraw's raw1394.h can use the ANSI versions.

> That makes sense. There is only one big disadvantage I see. Now it is 
> very easy to use developments versions of linux1394 by just replacing 
> /usr/src/linux/drivers/ieee1394 with what you checkout from svn. I the 
> files are spread over several directories within the kernel source tree, 
> it is much more complicated to maintain this (just doing "svn up" in 
> /usr/src/linux/drivers/ieee1394 would not be enough then).

Yes, I understand... I do enjoy the simplicity of replacing
drivers/ieee1394... It's partly kernel's fault - there should be a way
to distribute user-visible API headers in different directories, just
like it's possible to distribute kernel configuration options. (or
maybe Linus likes it this way, to discourage people from changing the
user API too often :). 

I won't mention the
controversial-source-control-system-that-starts-with-B. (Oops, guess I
just did).

Anyway, I am fairly happy with the status quo. I will commit some
changes shortly that remove kernel-only parts from ieee1394/raw1394.h,
and I'll rename the arm_* structures in libraw's raw1394.h. The other
issues can be dealt with later.

Regards,
Dan



