From: Ben Collins <bcollins@debian.org>
Subject: Re: csr1212 status
Message-ID: <20030625141720.GB8208@phunnypharm.org>
References: <1055997099.1363.110.camel@dell> <20030619122925.GA542@hopper.phunnypharm.org> <1056041774.6045.7118.camel@stevek> <20030619155611.GE542@hopper.phunnypharm.org> <1056043863.9714.7133.camel@stevek> <1056070958.9714.7169.camel@stevek> <20030620003513.GO542@hopper.phunnypharm.org> <1056076964.1363.177.camel@dell> <20030620052423.GA948@phunnypharm.org> <1056145869.6045.7247.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1056145869.6045.7247.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 25 08:29:59 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Fri, Jun 20, 2003 at 02:51:05PM -0700, Steve Kinneberg wrote:
> I have a couple of questions about using the exact same code files for
> both user space and kernel space.  One is logistical and the other is
> technical.

The only reason I propose making this set of files compilable for
userspace and kernel space is that linux1394 (and ieee1394 for that
matter) is not the only user of csr1212. So I would like to reduce
future duplication of work by turning this into a generic API for
handling csr1212.

Eventually I want to get rid of the linux/list.h usage and use normal
doubly linked lists, further increasing the portability.

Also, I envision userspace usage for linux1394 being somewhat of a
crutch. You see, if we want to pass the csr between userspace and kernel
space, we can't use the internal struct format. That's be too much crud
being passed around (lots of pointers being copied and memory being
assured, etc.). So our best bet is to generate a raw rom, along with
possible extended space and pass that to userspace.

Userspace could then use the csr1212.[ch] files to parse this format.
Userspace could then, optionally, for local controllers, modify the
structs it parsed, generate a new raw csr and pass it back to the kernel
to modify the host controllers csr (e.g. to report userspace buses,
userspace implementations of devices like DV, AVC, SBP, etc.).

So applications would simply copy the csr1212.[ch] from linux1394 on an
as needed basis, but it would not require syncing API's between kernel
and userspace, so there is no strict requirement.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



