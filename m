Message-ID: <3F46333C.7000908@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: csr1212 and updating the config rom from user space
References: <1059500775.6711.1347.camel@stevek.acms.com>
In-Reply-To: <1059500775.6711.1347.camel@stevek.acms.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug 22 08:17:03 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Sorry for this late reply to your posting. Unfortunately I was not able
to follow the mailing list for several months, and now it took me some
time to catch up (there were several hundred postings meanwhile...).

Steve Kinneberg wrote:
> I'm working on a mechanism that user space programs can use to add,
> modify, and remove sub-trees in the config rom.

Fine.

>  The user space program
> would use csr1212.[ch] directly to create its own keyval tree of just
> the items it wants in the config rom that is to be attached to the root
> directory.  The user space program then creates a config rom image of
> just its sub-tree.  It then uses libraw1394 to pass the sub-tree image
> to the kernel space code where the sub-tree is parsed back into a keyval
> tree and attached to the root directory.  The kernel code would return
> an identifier that is unique to the raw1394 file handle that the
> sub-tree came from.

I am not sure, what you want to parse. I think, it is not necessary to 
parse the complete sub-tree. There is no need to parse the added leaves 
and directories. The kernel could just take them as a chunk of data and 
put them into an continous area within the configuration ROM. The only 
reason for parsing them would be to check if the application created the 
correct CRCs. But I think this check should rather be done in user 
space. Another question is, if subtrees with wrong CRCs should be 
rejected or added with the incorrect CRC or corrected silently. I would 
propose the second approach (at least for the kernel side; libraw1394 
might reject them).
The only thing that needs to be parsed are the entries for the root 
directory. How do you intend to hand over these entries? I see two 
possibilities:
1) The sub-tree image starts with a short directory (length/CRC followed 
by the key/value quadlets) containing the entries for the root 
directory. This directory would then be broken up and added to the root 
directory. The rest of the subtree would then be copied to some location 
within the configuration ROM and the offsets in the root directory would 
be adapted accordingly.
2) The entries for the root directory could be a separate argument of 
the new function.

I also want to stress one issue that could be overlooked: Although we 
talk about "subtrees", we must keep in mind that the config ROM is not a
tree, but (at least of IEEE 1212-2001) a more general graph. There
might, for instance, be a unit directory that is pointed to from the
root directory _and_ from from an instance directory (see figure 15 in
IEEE 1212-2001). Or there could be a feature directory, which is 
referenced by an instance directory and some unit directories.
Therefore, whatever interface we decide to use, there must be an 
opportunity to add more than one entry to the root directory. We must be 
able to add an instance directory toghether with a unit diretory within 
that instance directory. Fortunately this condition seems to be 
fulfilled by your approach.
Furthermore I am not sure, whether there might be applications that need 
the possibility to add entries to existing directories (for example add 
a unit directory to an existing instance directory). But if we define an 
interface allowing to manipulate arbitrary directories, things get 
really complicated.

These problems were the main reasons, why I only implemented functions 
to manipulate the complete configuraton ROM image. But if we find a 
better interface, it would be fine.

> The way I envision the interface changing is that the get_config_rom()
> function or its replacement would become deprecated.  The rom_version
> parameter would be changed to rom_generation and match the generation
> number in the bus info block.  get_config_rom() would no longer be
> involved in the config rom update process.  It use would be deprecated
> because the same information is available through block read request of
> the local node.

This is not completely true. The old get_config_rom() tells you the size
of the config ROM image. Using a block read request, you will have to 
read the complete 1024 bytes block (in the current implementation this 
will fail with address error, if the image is smaller than 1024 bytes) 
and then parse it to get its length. This might be no problem, I just 
wanted to note that get_config_rom gives a bit more information than a 
block read request.

> The semantics of the update_config_rom() function or its replacement
> would be significantly different.  The rom_version parameter would be
> replaced with a configrom_dir_id parameter.  When the update function is
> called with a sub-tree image and configrom_dir_id = 0, the sub-tree is
> added to the full config rom at the root directory.  The update routine
> will return an id number for the sub-tree that was just added.  If the
> update function is called with a sub-tree image and configrom_dir_id is
> set to a previously returned value, then the sub-tree associated with
> the configrom_dir_id number will be replaced with the new sub-tree.  If
> the update function is called with no sub-tree and configrom_dir_id is
> set, then the associated sub-tree will be deleted.  configrom_dir_id
> numbers would be assigned on a per handle basis.

Sounds reasonable.

BTW. I am not sure, if we have to remove the old update_config_rom 
function. We could retain it for compatibility reasons and mark it as 
deprecated. We should just make clear in the documentation that the 
modifications will be lost, after someone calls the new function.

One real advantage of your approach is, that the configuration ROM can
automatically be cleaned up, if the application crashes. Now I use a
simple standalone tool to overwrite the config ROM with a previously
stored image for that purpose, but automatic cleanup would definitely be
better.

Manfred




