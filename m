Subject: Re: csr1212 status
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030625141720.GB8208@phunnypharm.org>
References: <1055997099.1363.110.camel@dell>
	<20030619122925.GA542@hopper.phunnypharm.org>
	<1056041774.6045.7118.camel@stevek>
	<20030619155611.GE542@hopper.phunnypharm.org>
	<1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek>
	<20030620003513.GO542@hopper.phunnypharm.org>
	<1056076964.1363.177.camel@dell> <20030620052423.GA948@phunnypharm.org>
	<1056145869.6045.7247.camel@stevek>  <20030625141720.GB8208@phunnypharm.org>
Message-Id: <1056564002.26642.7557.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 25 11:01:01 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Wed, 2003-06-25 at 07:17, Ben Collins wrote:
> On Fri, Jun 20, 2003 at 02:51:05PM -0700, Steve Kinneberg wrote:
> > I have a couple of questions about using the exact same code files for
> > both user space and kernel space.  One is logistical and the other is
> > technical.
> 
> The only reason I propose making this set of files compilable for
> userspace and kernel space is that linux1394 (and ieee1394 for that
> matter) is not the only user of csr1212. So I would like to reduce
> future duplication of work by turning this into a generic API for
> handling csr1212.
> 
> Eventually I want to get rid of the linux/list.h usage and use normal
> doubly linked lists, further increasing the portability.

The macros in linux/list.h are very convenient.  I think it would be a
waste, to write from scratch, our own doubly linked list routines.  If
you don't want the userspace to use linux/list.h, I think it would make
more sense to copy them over.

> 
> Also, I envision userspace usage for linux1394 being somewhat of a
> crutch. You see, if we want to pass the csr between userspace and kernel
> space, we can't use the internal struct format. That's be too much crud
> being passed around (lots of pointers being copied and memory being
> assured, etc.). So our best bet is to generate a raw rom, along with
> possible extended space and pass that to userspace.

I think that userspace usage may exceed that of kernel space.  The sbp2
and eth1394 drivers will typically be loaded once per powerup on a
"production" system, whereas userspace programs will more likely start
and exit several times causing their associated unit directories to be
added and removed every time they start and stop.

> 
> Userspace could then use the csr1212.[ch] files to parse this format.
> Userspace could then, optionally, for local controllers, modify the
> structs it parsed, generate a new raw csr and pass it back to the kernel
> to modify the host controllers csr (e.g. to report userspace buses,
> userspace implementations of devices like DV, AVC, SBP, etc.).

I think I see where you are going now.  Your idea is to parse the
ConfigROM image every time a change is to be made to it and the
ConfigROM image would be the primary source of information.  My idea is
to make the keyval tree the primary source and it could be modified
without the parsing step.  Parsing would be used to transform ConfigROMs
in remote nodes into a more manageable structure.

> 
> So applications would simply copy the csr1212.[ch] from linux1394 on an
> as needed basis, but it would not require syncing API's between kernel
> and userspace, so there is no strict requirement.

I had envisioned that instead of an application just copying
csr1212.[ch] directly into their code, that a library would be created
(possibly called libcsr1212) that applications would use.  I think that
this route will help to contain bugs in csr1212.[ch] to just 2
locations: the kernel and libcsr1212.  I'm sure I've demonstrated my
ability to write imperfect code.

What do you think about this idea...  Instead of the kernel generating a
ConfigROM image that gets passed to userspace, parsed by userspace,
modified by userspace, generate updated image by userspace, copied back
to kernel space, parsed and/or used directly by kernel space, we setup
user space to simply create a sub-tree, generate an image, copy the
sub-tree image to kernel space, kernel space parse the sub-tree,
attaches the sub-tree to the root directory, and generates the final
image.

This way the amount of image generation and parsing is reduced, the
amount of data copied between user and kernel space is reduced and will
force the current generate image function to be broken up into more
easily maintainable chunks.

I think this will work considering that userspace programs should not be
modifying instance and unit directories setup by kernel space modules
and vice versa.  A/V protocol related instance and unit directories will
be separate directories from the unit directories specified by RFC 2734,
etc.

As far as attaching a sub-tree image to the keyval tree in kernel space,
that is actually dependent upon how the bus code is implemented.  In
other words  raw1394/libraw1394 would need new calls to provide the
following capabilities: attach sub-tree and delete sub-tree.  By making
the attachment of sub-trees a bus dependent feature, it frees the
libcsr1212 code from needing an interface into the kernel.

This mechanism should also work quite well in a userspace only
environment.  A userspace daemon could be written that controls some
other type of IEEE 1212 compliant bus and other programs could add and
remove their respective unit directories using a communication path of
their choice with the daemon.  This will be possible because libcsr1212
will have the ability to generate a complete ConfigROM image.

What are your feelings on making a libcsr1212?  Personally, I think it
makes more sense than copying csr1212[ch] into programs like Kino,
Coriander, GScanbus, Francois's image generator tool, an SBP2 device
emulator, Xine module, and any other unforeseen programs; especially
when it comes to limiting bug propagation and getting out bug fixes.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




