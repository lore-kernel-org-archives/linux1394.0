Subject: Re: csr1212 and updating the config rom from user space
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <3F46333C.7000908@ict.tuwien.ac.at>
References: <1059500775.6711.1347.camel@stevek.acms.com>
	 <3F46333C.7000908@ict.tuwien.ac.at>
Message-Id: <1061575677.6662.221.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 22 11:10:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manfred Weihs <weihs@ict.tuwien.ac.at>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2003-08-22 at 08:14, Manfred Weihs wrote:
[...snip...]
> Steve Kinneberg wrote:
> >  The user space program
> > would use csr1212.[ch] directly to create its own keyval tree of just
> > the items it wants in the config rom that is to be attached to the root
> > directory.  The user space program then creates a config rom image of
> > just its sub-tree.  It then uses libraw1394 to pass the sub-tree image
> > to the kernel space code where the sub-tree is parsed back into a keyval
> > tree and attached to the root directory.  The kernel code would return
> > an identifier that is unique to the raw1394 file handle that the
> > sub-tree came from.
> 
> I am not sure, what you want to parse. I think, it is not necessary to 
> parse the complete sub-tree. There is no need to parse the added leaves 
> and directories. The kernel could just take them as a chunk of data and 
> put them into an continous area within the configuration ROM. The only 

Actually, the reason for parsing the entire sub-tree is that the entire
ConfigROM is maintained in the nodes of a tree rather than a flat array
of quadlets.  The ConfigROM as read by remote nodes is just an image
that is an output of the internal tree representation.  By parsing the
image passed from user space back into a tree allows the kernel code to
handle the nodes from user space in the same manner as nodes created
inside the kernel.

> reason for parsing them would be to check if the application created the 
> correct CRCs. But I think this check should rather be done in user 
> space. Another question is, if subtrees with wrong CRCs should be 
> rejected or added with the incorrect CRC or corrected silently. I would 
> propose the second approach (at least for the kernel side; libraw1394 
> might reject them).
> The only thing that needs to be parsed are the entries for the root 
> directory. How do you intend to hand over these entries? I see two 
> possibilities:
> 1) The sub-tree image starts with a short directory (length/CRC followed 
> by the key/value quadlets) containing the entries for the root 
> directory. This directory would then be broken up and added to the root 
> directory. The rest of the subtree would then be copied to some location 
> within the configuration ROM and the offsets in the root directory would 
> be adapted accordingly.
> 2) The entries for the root directory could be a separate argument of 
> the new function.

I do option 1.

> 
> I also want to stress one issue that could be overlooked: Although we 
> talk about "subtrees", we must keep in mind that the config ROM is not a
> tree, but (at least of IEEE 1212-2001) a more general graph. There
> might, for instance, be a unit directory that is pointed to from the
> root directory _and_ from from an instance directory (see figure 15 in
> IEEE 1212-2001). Or there could be a feature directory, which is 
> referenced by an instance directory and some unit directories.

I used the term "tree" and "sub-tree" because CSR1212 used the term
tree.  Also, I tended to think of the ConfigROM as being similar to a
filesystem's directory tree in some respects.  A unit directory that is
reference by both the root directory and one or more instance
directories could be thought of as being analogous to a filesystem
directory hard-linked to multiple parent directories.  Directed acyclic
graph would probably be a more precise description, however.

> Therefore, whatever interface we decide to use, there must be an 
> opportunity to add more than one entry to the root directory. We must be 
> able to add an instance directory toghether with a unit diretory within 
> that instance directory. Fortunately this condition seems to be 
> fulfilled by your approach.

I'm close to sending out a patch to raw1394/libraw1394 and a simple test
program that demonstrates exactly that.

> Furthermore I am not sure, whether there might be applications that need 
> the possibility to add entries to existing directories (for example add 
> a unit directory to an existing instance directory). But if we define an 
> interface allowing to manipulate arbitrary directories, things get 
> really complicated.

I've thought a little bit about that as well.  And yes, it does make
things complicated.  I decided not to support user space manipulating
arbitrary directories for that reason and because I didn't see a need
for user space applications to manipulate parts of the tree that it is
not concerned with.  For the most part, a user space application will
want to add unit/instance directories to advertise capabilities that
they provide.  All the information that they are concerned with is in
their unit/instance directories.  The only exception that I see to that
is possibly adding a keyword to or removing a keyword from a keyword
leaf located in the root directory.  If that is the case, I think a
separate interface could be made for that.

> 
> These problems were the main reasons, why I only implemented functions 
> to manipulate the complete configuraton ROM image. But if we find a 
> better interface, it would be fine.
> 
> > The way I envision the interface changing is that the get_config_rom()
> > function or its replacement would become deprecated.  The rom_version
> > parameter would be changed to rom_generation and match the generation
> > number in the bus info block.  get_config_rom() would no longer be
> > involved in the config rom update process.  It use would be deprecated
> > because the same information is available through block read request of
> > the local node.
> 
> This is not completely true. The old get_config_rom() tells you the size
> of the config ROM image. Using a block read request, you will have to 
> read the complete 1024 bytes block (in the current implementation this 
> will fail with address error, if the image is smaller than 1024 bytes) 
> and then parse it to get its length. This might be no problem, I just 
> wanted to note that get_config_rom gives a bit more information than a 
> block read request.

The parsing routines in the csr1212 code actually control what and how
much of the ConfigROM to read.  I don't have a copy of ISO/IEC
13213:1994 (aka IEEE 1212-1991), but from 1394-1995, 1394a-2000,
1212-2001, a message from Ben, and personal experience, reading the
ConfigROM from remote device in an efficient manner is a complete mess. 
1394-1995 says nothing about block reads of the ConfigROM, 1394a-2000
says that regardless of the max_rom field in the bus info block, the
entire bus info block should be readable in a single block read
request.  1212-2001 states that the entire 1024 bytes of the ConfigROM
shall not return an address error.  Unfortunately, just about every
FireWire device will only support quadlet read requests to the ConfigROM
area.  The csr1212 code attempts block reads, but will fall back to
quadlet reads when block reads fail.  It also tries to minimize reading
of remote devices by only reading quadlets on demand.

[...snip...]
> BTW. I am not sure, if we have to remove the old update_config_rom 
> function. We could retain it for compatibility reasons and mark it as 
> deprecated. We should just make clear in the documentation that the 
> modifications will be lost, after someone calls the new function.

It is impossible to combine the old interface with the new
structure/interface.  The new method allows different modules direct
control over their sub-trees.  For example, eth1394 will keep a pointer
to the unit directory that it created.  If the old API is kept around,
how would the tree from the old API be reconciled with the internally
maintained tree.  Would the internally maintained tree simply be hidden
and eth1394's changes would not be reflected in the tree supplied by the
old API? Or would the internal tree be replaced by one parsed from the
old API and eth1394 now has invalid pointers.

> 
> One real advantage of your approach is, that the configuration ROM can
> automatically be cleaned up, if the application crashes. Now I use a

Yes, that has been quite helpful while developing my test code. ;)

Another advantage is that there are no race conditions created by
checking the generation, updating the local copy if out of date,
modifying the local copy, then writing the modified local copy back.

> simple standalone tool to overwrite the config ROM with a previously
> stored image for that purpose, but automatic cleanup would definitely be
> better.
> 
> Manfred

Thanks for your comments,
-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




