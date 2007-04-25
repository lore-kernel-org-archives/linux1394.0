Subject: valgrind and libraw1394
From: Jon Schewe <jon.schewe@honeywell.com>
Date: Wed, 25 Apr 2007 06:03:12 -0500
Message-Id: <1177498992.2689.111.camel@jon.mn.mtu.net>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I'm writing an application that uses libdc1394 and thus libraw1394 and
I'm trying to track down all of my memory errors using valgrind.
However I've found that valgrind doesn't like the way that the DMA mode
of libraw1394 sending pointers to the kernel and the kernel writing to
the memory.

I've done some research on valgrind and how it checks memory and it
turns out that one can make calls to the macros
VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE() and
VALGRIND_CHECK_MEM_IS_DEFINED() macros from valgrind/memcheck.h to solve
this issue.

Has anyone else thought of doing this before and is the community open
to patches of this sort?  It would most likely involve including
valgrind.h and memcheck.h in the libraw1394 distribution for building on
systems that don't have valgrind installed.  These two headers are
licensed under the BSD license to allow them to be included in any
project.


________________________________________________________________________

http://lug.htc.honeywell.com/people/jschewe [Honeywell Intranet Only]
Help Jen and I fight cancer by donating to the Leukemia & Lymphomia
Society
Here's our website: http://www.active.com/donate/tntmn/tntmnJSchewe
*My views may not represent those of my employers



