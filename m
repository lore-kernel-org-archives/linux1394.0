Subject: Re: Best way to iso receive in kernel space?
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3DB613D4.8020900@maasdigital.com>
References: <20021022145345.B8137@morpheus>
	<3DB5B0E2.9080302@softwarekombinat.de>  <3DB613D4.8020900@maasdigital.com>
Message-Id: <1035395755.3101.73.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct 23 11:03:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2002-10-22 at 23:13, Dan Maas wrote:
> 
> Back when I wrote dv1394 I didn't have much experience with ISO 
> transmission so I thought it was necessary to handle all of the DV 
> protocol handling in kernel space. Now I have a much better 
> understanding of the process, and I am certain that protocol handling 
> belongs in user space. The savings in code complexity alone are 
> tremendous. dv1394 is 3000+ lines of quite complicated kernel code. The 
> new rawiso infrastructure is far more general, and the implementation is 
> much simpler. The user-space utilities for DV protocol handling amount 
> to less than 500 lines of simple code.

Yes, but users are telling me they really like dv1394 esp. its ability
to cat to/from raw streams! I kind of see your point though. One pain
prior to dv1394 was that the code for transmission was not consolidated
into a lib. I believe with the new rawiso code, we ought to make a
prominant library for the various IEC 61883 formats along with utilites
that operate on stdin and stdout for using as filters in pipes. I am
willing to start helping soon because I am becoming familiar with the
code as I have been trying to fixup dv1394 reception... last nite I
killed my /usr/bin/X11 while debugging :( Also, because I want to
resurrect mpeg2-ts.
 
> Also, as some list members have been pointing out recently, dv1394 is 
> not quite up to the 1394 spec for ISO operations. To be fully compliant, 
> we have to handle ISO bandwidth allocation and add some stuff to the 
> ConfigROM. I'd much rather accomplish these things in user-space than 
> pollute the kernel with them.

Yep, despite the fact that there is the cmp module, an engineer I worked
with preferred userspace control. Another client is currently paying me
to make a LGPL lib for plug control and hosting via the address range
mapping features provided my Manfred Weihs (not working correctly in
current Subversion rev). I plan to call it either libplug1394 (current
name) or libcmp1394 (if I attempt to automate these high level
procedures) and put it in the libavc1394 project. This week, I also
started to add basic ConfigROM manipulation routines intended to also
work with the new raw1394-based features from Manfred Weihs.





