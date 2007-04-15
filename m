Date: Sat, 14 Apr 2007 21:49:28 -0700
From: Randy Dunlap <rdunlap@xenotime.net>
Subject: Re: endian correctness of libiec61883
Message-Id: <20070414214928.f6eedc1a.rdunlap@xenotime.net>
In-Reply-To: <4621473D.6050209@joow.be>
References: <4621473D.6050209@joow.be>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Pieter Palmers <pieterp@joow.be>
Cc: linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>

On Sat, 14 Apr 2007 23:27:25 +0200 Pieter Palmers wrote:

> Dear all,
> 
> We copied the packet definition from the ieee61883-private.h header file 
> for use in FreeBoB, and users reported compatibility issues with PPC 
> architectures. After debugging we found out that the definition we used 
> doesn't work. Hence that of libiec61883 won't work I guess.
> 
> The attached patch fixes this. Is libiec61883 tested on PPC?

However, the C standard states:

"The order of allocation of bit-fields within a unit (high-order to
low-order or low-order to high-order) is implementation-defined."

IOW, to make this struct be represented the same on any
implementation (or architecture), it should not use bit-fields at all.

---
~Randy
*** Remember to use Documentation/SubmitChecklist when testing your code ***



