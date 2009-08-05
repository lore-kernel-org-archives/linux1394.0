Date: Wed, 5 Aug 2009 14:53:45 +0200
Subject: Re: New Stack or Old Stack on PPC
Message-ID: <20090805125345.GZ10404@ltw.loris.tv>
References: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
MIME-Version: 1.0
In-Reply-To: <5E83C7A2-A17E-4B03-A794-89210C2FC652@mhlabs.com>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On Tue, Aug 04, 2009 at 05:38:50PM -0400, B.J. Buchalter wrote:

> Hi folks,

Hi!

> I reported a bug on the list with a patch for libraw1394 w.r.t.  
> firewire-core, but received no comment about it.

Huu? I just checked my archive, and I only see one other message from
you ("Problem on bus topology change in 2.6.30/juju/libraw1394 on PPC"),
but none with a patch.

I don't see a bug report, either.

Normally, if you post a bug report (to the kernel's bug tracker or
probably even to this list, it's low traffic), s5s6 comes along and
fixes it. ;)

In case of libraw1394 patches, somebody, i.e. s5r6, would review it and
forward it to Dan Dennedy who runs the libraw1394 repository.

I did this some months ago, no problems back then.


Perhaps your mail got lost on the way. If reposting doesn't help, feel
free to send the patch to me directly. I can test it, forward it to the
list and so on.

> I have been trying to mount a 1394 HD on my dev board with the new  
> stack, and the device fails to mount. If I load the old stack, the  
> device mounts and I am able to use the filesystem.

Cleary, the new stack should be able to mount the disk.

> It is not clear to me if this is just a problem with the new stack's  
> SBP2 in general, or if it is more specifically an endian problem  
> (since I am running this on PPC and not intel).

We'd need to find out.

> I guess my question is -- where should I be putting my efforts -- into  
> trying to work with the new stack (because it is the future), or using  
> the old stack (because it basically works).

Depends on your needs. If you just need it now, you'd obviously use the
old stack. However, the new stack is the future and mounting a disk
should be possible, also on PPC.

So if you like to help sorting this out, we'd happily give it a whirl.

> Are there any specific downsides to the new stack?

   http://ieee1394.wiki.kernel.org/index.php/Juju_Migration#Compatibility_and_stability


> Are bug reports appreciated and acted upon, or is FireWire sort of on  
> hold here?

No, absolutely not. Please post. ;)


HTH

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver

In A World Without Fences Who Needs Gates?



