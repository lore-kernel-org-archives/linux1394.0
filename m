Message-ID: <3FCFB870.4090403@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: ISO rx modes patch breaks backwards compatibility
References: <20031203012131.GA6988@indigita.com> <32003.1070435640@www58.gmx.net>
In-Reply-To: <32003.1070435640@www58.gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Dec  4 14:44:05 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Alexander Neundorf wrote:
>>on how to write an app that will work with kernels both before and 
>>after this patch goes in? 
>> 
> I'm afraid there's no way around it. 

In fact there would be a way around. The raw1394 module has a version 
number number identifying the version of the kernel-userspace API. 
Unfortunately this version number was never increased during the last 
releases of linux1394 and libraw1394.

When calling raw1394_new_handle, libraw1394 and the raw1394 kernel 
module will negotiate the version of the used protocol. libraw1394 
requests a version number, and the kernel either accepts it or returns 
RAW1394_ERROR_COMPAT and the version number supported by the kernel 
number. The current version number is 4 since the last release of 
libraw1394 by Andreas Bombe (i.e. libraw1394 0.9).
Libraw1394 requests version 4. If the kernel only supports version 3 
(which is only true for really old versions of the driver used in Linux 
2.0 kernels) it will also work with version 3.
The kernel does the same: It accepts protocol version 3 and 4 (the only 
difference is that version 4 reports the IRM id to user space; version 3 
did not). So according to these version numbers current kernels could 
work with very old versions of libraw, and current versions of libraw 
could also work with very old versions of the drivers.

We should have increased this version number whenever we changed  this 
API in released kernels (e.g. when adding the ARM stuff or the rawiso 
API). Unfortunately we did not do this.

To solve the problem for the future, I would propose that we define 
version 4 as the protocol used in Linux 2.4.23 (i.e. the latest released 
stable kernel) and increase it whenever there is any change in the 
kernel-user API. Since we already had such change, we should immediately 
increase RAW1394_KERNELAPI_VERSION to 5 in trunk.
We still have the problem, that libraw1394 cannot distinguish between
the drivers in Linux 2.4.0 to 2.4.23 (although they support different 
features like ARM and rawiso), but we can fix this for future versions.

Another question is, whether the module and libraw1394 should only 
support one version or if they should also support older versions.

Any comments?

Manfred




