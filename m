Message-Id: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
From: "B.J. Buchalter" <bj@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v935.3)
Subject: New Stack or Old Stack on PPC
Date: Tue, 4 Aug 2009 17:38:50 -0400
Content-Type: text/plain; charset=US-ASCII; format=flowed; delsp=yes
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi folks,

I am trying to understand the best path forward for my development  
with FireWire on linux.

I understand that there are two driver stacks.

ieee1394 is older, and appears to be better tested, but it seems like  
development on it is over
firewire-core is newer, and does not appear to be as robust, but is  
under active development

I reported a bug on the list with a patch for libraw1394 w.r.t.  
firewire-core, but received no comment about it.

I have been trying to mount a 1394 HD on my dev board with the new  
stack, and the device fails to mount. If I load the old stack, the  
device mounts and I am able to use the filesystem.

It is not clear to me if this is just a problem with the new stack's  
SBP2 in general, or if it is more specifically an endian problem  
(since I am running this on PPC and not intel).

I guess my question is -- where should I be putting my efforts -- into  
trying to work with the new stack (because it is the future), or using  
the old stack (because it basically works).

Are there any specific downsides to the new stack?

Are bug reports appreciated and acted upon, or is FireWire sort of on  
hold here?

Any guidance on this by folks who know would be very much appreciated.

Thanks in advance!!

B.J. Buchalter




