Subject: Re: csr1212 status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030625170457.GH8208@phunnypharm.org>
References: <1056041774.6045.7118.camel@stevek>
	<20030619155611.GE542@hopper.phunnypharm.org>
	<1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
	<20030620003513.GO542@hopper.phunnypharm.org>
	<1056076964.1363.177.camel@dell> <20030620052423.GA948@phunnypharm.org>
	<1056145869.6045.7247.camel@stevek> <20030625141720.GB8208@phunnypharm.org>
	<1056564002.26642.7557.camel@stevek> 
	<20030625170457.GH8208@phunnypharm.org>
Message-Id: <1056568423.6044.7603.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 25 12:14:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-06-25 at 10:04, Ben Collins wrote:
> There's nothing simpler than
> 
> struct foo {
> 	struct foo *next, *prev;
> 	...
> };
> 
> 
> The kernel level lists are there for kernel sanity. It also takes
> advantage of prefetch. You'd have to port list.h to userspace in order
> to make csr1212 compile in userspace. Why waste the time to duplicate
> list.h in userspace when we can contain csr1212 to itself (which is the
> idea anyway)?
> 
> Also, I hate seeing libraries that are just a .so/.a of a single source
> file. csr1212 doesn't even need autoconf cruft, because it should be so
> simple that it barely needs libc. 99%-100% of it should just be C
> constructs and not C library calls.
> 
> I don't think we need to be making the endall csr1212 implementation.
> This should just be a very simple and basic parser and creator. So small
> and simple that you can take csr1212.[ch], drop it into your source dir,
> add csr1212.o to the makefile objs, and start adding calls to it in your
> code. There shouldn't need to be anything more than that. If someone
> wanted to make a libcsr1212, they would probably make it a complex
> wrapper around csr1212.[ch].

I see your point.  I'll start looking into linux/list.h removal after
I've finished the incremental, on-demand parsing (which should be done
soon) and get it committed.

> 
> > What do you think about this idea...  Instead of the kernel generating a
> > ConfigROM image that gets passed to userspace, parsed by userspace,
> > modified by userspace, generate updated image by userspace, copied back
> > to kernel space, parsed and/or used directly by kernel space, we setup
> > user space to simply create a sub-tree, generate an image, copy the
> > sub-tree image to kernel space, kernel space parse the sub-tree,
> > attaches the sub-tree to the root directory, and generates the final
> > image.
> 
> What about tools that actually want to parse csr1212 images directly,
> like gscanbus? Also, I was going to export this image via /sys/ in 2.5
> kernels.

The userspace csr1212 will still have full parse capability.

> 
> What about the case you speak of where it wants to add/remove
> directories on demand? How would it delete it? especially in the case
> where duplicates may occur.

The duplicate problem exists even if the userspace code parses the
entire tree looking for its portion to delete.  The idea with the
sub-tree image support is that it is actually up to the bus code to
handle how to deal with sub-trees.  The sub-tree capability does not
prevent full parsing, modification, and full generation.  It just allows
for reducing the amount of work needed to do the manipulations.

It can also be used to overcome the duplicate entry case as well.  For
example, with the sub-tree mechanism, the raw1394/libraw1394 code could
assign a unique tag id to the sub-tree that the userspace program then
uses when it deletes that sub-tree.  This can ensure that a particular
program can delete the correct sub-tree in the event of duplicates. 
There is no way for a program to be certain which entries belong to it
if the program must parse a ConfigROM and there are duplicate entries.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




