Subject: Re: csr1212 and updating the config rom from user space
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1060008376.16244.47.camel@dan>
References: <1059500775.6711.1347.camel@stevek.acms.com>
	 <1060008376.16244.47.camel@dan>
Message-Id: <1060016279.28870.47.camel@stevek.acms.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug  4 09:59:56 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-08-04 at 07:46, Dan Dennedy wrote:
> I am not aware of many projects using the current config ROM
> functionality of libraw1394. There is certainly Manfred's stuff. Other
> than that, there is an unreleased version of librom1394 using it, which
> is used by the low-profile ddr1394 project. So, I think the impact of an
> interface change here is fairly small, and it does not concern me since
> the change is a welcome improvement.
> My only suggestion would be to provide some macros or additional high
> level functions to add, update, or delete the subtree, which might
> affect how you name the common update_config_rom() function --
> raw1394_set_config_rom()?
> You also mention how Ids are assigned per handle. Can you elaborate
> more? Is this intended to provide some simple ownership protection for
> the application?

I'm adding a field to the file_info structure to hold pointers to the
keyval sub-trees that get added from user space.  It is an array of
csr1212_keyval pointers.  The ID number is just the index into that
array.  Not only, does it provide simple ownership protection, it also
allows for the sub-trees to be automatically removed if the user
application calls close() without cleaning up or happens to crash and
the kernel cleans up on the application's behalf  It also happened to be
a convenient place to put the sub-trees.

I'm using an array of keyval pointers so that a user space application
can create mulitple sub-trees on a single file handle.  This will be
useful in following IEEE 1212-2001.  IEEE 1212-2001 states that unit
directories should be placed in instance directories, so that it is
possible to have multiple instances of a given functionality on a single
node.  That spec also states to put the unit directory in the root
directory for compatibility with ISO/IEC 13213:1994.  Therefore, it is
conceivable that the application will need to make more than one
sub-tree.

I have some preliminary code, but I haven't had a chance to test it
yet.  Once I get something working, I'll send a patch out for
libraw1394.  If it is decided to commit that patch, I recommend it being
placed in a config-rom branch rather than trunk.


-- 
Steve Kinneberg
ACM Systems, Inc.
(916) 463-7987
kinnebergsteve at acmsystems dot com




