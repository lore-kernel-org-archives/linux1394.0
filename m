Subject: Re: linux 2.4 branch (sbp2 compile error)
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040922152239.155fbf7a.unrau@papillon.ru>
References: <20040922152239.155fbf7a.unrau@papillon.ru>
Message-Id: <1095894769.23337.13.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Sep 22 16:12:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Unrau Alexander <unrau@papillon.ru>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2004-09-22 at 05:22, Unrau Alexander wrote:
> What minimal version of of 2.4 kernel supported by current ieee1394
> branch linux-2.4?

I do not know, and I am not sure anyone here will be able to provide an
answer.

> I try compiling ieee1394 branch linux-2.4 rev1227 on linux kernel
> 2.4.19 and error occured
> 
> sbp2.c:2996: unknown field `highmem_io' specified in initializer
> 
> 
> May be need update this code
> 
>   #if LINUX_VERSION_CODE >= LinuxVersionCode(2,4,20) || defined CONFIG_HIGHIO
>       .highmem_io = 1,
>   #endif

I do not see that #if in rev 1227 in subversion in the linux-2.4 branch.
Anyways, if you disable CONFIG_HIGHIO in .config does it work?
Probably the second half of that #if should not be there or the ||
should be &&.





