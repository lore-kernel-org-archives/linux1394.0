Subject: Re: csr1212 and updating the config rom from user space
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1059500775.6711.1347.camel@stevek.acms.com>
References: <1059500775.6711.1347.camel@stevek.acms.com>
Message-Id: <1060008376.16244.47.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  4 07:48:08 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I am not aware of many projects using the current config ROM
functionality of libraw1394. There is certainly Manfred's stuff. Other
than that, there is an unreleased version of librom1394 using it, which
is used by the low-profile ddr1394 project. So, I think the impact of an
interface change here is fairly small, and it does not concern me since
the change is a welcome improvement.
My only suggestion would be to provide some macros or additional high
level functions to add, update, or delete the subtree, which might
affect how you name the common update_config_rom() function --
raw1394_set_config_rom()?
You also mention how Ids are assigned per handle. Can you elaborate
more? Is this intended to provide some simple ownership protection for
the application?

On Tue, 2003-07-29 at 13:46, Steve Kinneberg wrote:
> I'm working on a mechanism that user space programs can use to add,
> modify, and remove sub-trees in the config rom.  The user space program
> would use csr1212.[ch] directly to create its own keyval tree of just
> the items it wants in the config rom that is to be attached to the root
> directory.  The user space program then creates a config rom image of
> just its sub-tree.  It then uses libraw1394 to pass the sub-tree image
> to the kernel space code where the sub-tree is parsed back into a keyval
> tree and attached to the root directory.  The kernel code would return
> an identifier that is unique to the raw1394 file handle that the
> sub-tree came from.
> 
> This change impacts the libraw functions raw1394_update_config_rom() and
> raw1394_get_config_rom() along with their associated functions in the
> raw1394 driver.  Either those 2 functions need to be removed and
> replaced with similar functions that is compatible with the update
> method I described above or those 2 functions get modified in such a way
> that'll break the API.
> 
> Right now both functions are used to replace the entire config rom
> image.  The parameter rom_version used by both functions is the key to
> ensuring that updates from 2 different sources don't accidentally erase
> the other's update (kind of like a compare-and-swap lock request).
> 
> The way I envision the interface changing is that the get_config_rom()
> function or its replacement would become deprecated.  The rom_version
> parameter would be changed to rom_generation and match the generation
> number in the bus info block.  get_config_rom() would no longer be
> involved in the config rom update process.  It use would be deprecated
> because the same information is available through block read request of
> the local node.
> 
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
> 
> The code changes to libraw1394 may be small, but the changes to the API
> and how that API is used are not so insignificant and I would like to
> get some feed back as to how others feel about this API change.
> 
> Thanks in advance for any thoughts anyone can provide.




