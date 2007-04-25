Subject: RE: valgrind and libraw1394
From: Jon Schewe <jon.schewe@honeywell.com>
In-Reply-To: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
References: <BBAE756DD108364190F99D76BF1B41010783F9@srv-com-1-bode.bode.local>
Date: Wed, 25 Apr 2007 09:51:50 -0500
Message-Id: <1177512710.23048.165.camel@mn65-eggplant.htc.honeywell.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: =?ISO-8859-1?Q?H=E4nel?= Matthias <mhaenel@baumergroup.com>
Cc: linux1394-devel@lists.sourceforge.net

The problem is this.  The memory is written by the kernel outside of
userspace, therefore valgrind cannot verify the memory and it spews out
lots and lots of memory errors and it's very difficult to find errors in
the libdc1394 libraries and in my code that depends on dc1394.

I'll see if I can get the appropriate changes made to the 1.2.1 source
and post the patches.

On Wed, 2007-04-25 at 16:46 +0200, Hänel Matthias wrote:
> Hello Jon,
> 
> I did valgrind debugging and memory leak tracking approx. a year ago. 
> I found some minor problems and they are fixed now in libraw1394. In
> your case these macros will disable the vagrind detector I doubt they
> are real bugs. Providing patches is always a good idea from my point 
> of view. But as far as I can see you would propose a partly workaround 
> just for the decting engine. I am not quite sure if it's good to have 
> these macros in production code.
> 
> regards
> Matthias
> 
> -----Original Message-----
> From: linux1394-devel-bounces@lists.sourceforge.net
> [mailto:linux1394-devel-bounces@lists.sourceforge.net]On Behalf Of Jon
> Schewe
> Sent: Wednesday, April 25, 2007 1:03 PM
> To: linux1394-devel@lists.sourceforge.net
> Subject: valgrind and libraw1394
> 
> 
> I'm writing an application that uses libdc1394 and thus libraw1394 and
> I'm trying to track down all of my memory errors using valgrind.
> However I've found that valgrind doesn't like the way that the DMA mode
> of libraw1394 sending pointers to the kernel and the kernel writing to
> the memory.
> 
> I've done some research on valgrind and how it checks memory and it
> turns out that one can make calls to the macros
> VALGRIND_MAKE_MEM_DEFINED_IF_ADDRESSABLE() and
> VALGRIND_CHECK_MEM_IS_DEFINED() macros from valgrind/memcheck.h to solve
> this issue.
> 
> Has anyone else thought of doing this before and is the community open
> to patches of this sort?  It would most likely involve including
> valgrind.h and memcheck.h in the libraw1394 distribution for building on
> systems that don't have valgrind installed.  These two headers are
> licensed under the BSD license to allow them to be included in any
> project.
> 
> 
> ________________________________________________________________________
> 
> http://lug.htc.honeywell.com/people/jschewe [Honeywell Intranet Only]
> Help Jen and I fight cancer by donating to the Leukemia & Lymphomia
> Society
> Here's our website: http://www.active.com/donate/tntmn/tntmnJSchewe
> *My views may not represent those of my employers
> 
> -------------------------------------------------------------------------
> This SF.net email is sponsored by DB2 Express
> Download DB2 Express C - the FREE version of DB2 express and take
> control of your XML. No limits. Just data. Click to get it now.
> http://sourceforge.net/powerbar/db2/
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

________________________________________________________________________

http://lug.htc.honeywell.com/people/jschewe [Honeywell Intranet Only]
Help Jen and I fight cancer by donating to the Leukemia & Lymphomia
Society
Here's our website: http://www.active.com/donate/tntmn/tntmnJSchewe
*My views may not represent those of my empoyers



