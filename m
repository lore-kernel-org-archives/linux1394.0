Subject: Re: libraw1394 config rom update patches
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <20030908230721.GR18142@phunnypharm.org>
References: <1063055602.14216.60.camel@stevek.acms.com>
	 <20030908230721.GR18142@phunnypharm.org>
Message-Id: <1063129693.14216.161.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Sep  9 12:54:52 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Francois Retief <fgretief@sun.ac.za>, Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-09-08 at 16:07, Ben Collins wrote:
> On Mon, Sep 08, 2003 at 02:13:23PM -0700, Steve Kinneberg wrote:
> > All,
> > Here is my proposed patch to raw1394/libraw1394 to allow user space
> > programs to update the 1394 ConfigROM.  This patch does depend on
> > csr1212.[ch] being included in libraw1394.  I'm primarily looking for
> > comments on this patch.  Should it be accepted, I would recommend that
> > the libraw1394 changes be put into a config-rom branch rather than the
> > trunk so that the trunk version will continue to work properly with the
> > trunk version of the kernel driver.
> 
> Looks good at first glance. However, I would prefer that a libraw1394
> with the config-rom stuff included will still work with pre-config-rom
> kernels (e.g. trunk and branches/linux-2.4/).
> 
> What is it about the patches that makes it break libraw1394 on
> pre-config-rom kernels? Or is it just that certain functions will fail
> because of lack of features? If the new config-rom functions are the
> only thing that break in the pre-config-rom case, I don't much care
> about that so long as they fail gracefully.

Well, for starters, I reassigned the functionality of
raw1394_update_config_rom() to take a list of keyvals for placement in
the root directory.  That function now builds a sub-tree image that gets
passed to the kernel for inclusion in the keyval tree there.

As I tried explaining in an earlier thread (titled "csr1212 and updating
the config rom from user space"), the 2 methodologies of updating the
config rom are really not that compatible.  I believe that trying to
combine the 2 methodologies would be problematic.

One way to deal with it would be for both methodologies ignore each
other.  Unfortunately, the following scenario demonstrates danger with
it.

User space code makes a new ConfigROM and updates it using the old API. 
eth1394 is then loaded (or removed) which adds (or removes) a unit
directory to (from) the keyval tree and sets a flag telling the core
1394 code to update the ConfigROM from the keyval tree.  The user space
changes are lost.


Another possible way to deal with that would be for the kernel code
parses the full ConfigROM from old API.  The kernel code would also have
to somehow merge the tree that it is maintaining internally and the tree
that it parsed from user space.  Without this merging, unit directories
added by kernel drivers (i.e., eth1394) would messed up.  The kernel
driver would have a reference to one copy and the main tree would have a
reference to a different, independent copy.

The merging, however, would not be trivial.  The kernel code would have
to match unit directories and leaves and identify identical sub-tree
structures.  Then it would have to decide which copy to keep.


Another thing with the old API, the user space program must parse the
current ConfigROM, move the existing unit directories and leaves, and
update the offsets of those directories and leaves before it can add its
own stuff.

-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




