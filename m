Subject: Re: CSR1212 Image generation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <200306301023.58702.fgretief@sun.ac.za>
References: <200306301023.58702.fgretief@sun.ac.za>
Message-Id: <1056995385.26642.7946.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 30 10:50:15 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Francois Retief <fgretief@sun.ac.za>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Francois,
I'm in the process of redoing the generate and parse routines to deal
with the Extended ROM functionality.  Something that I hadn't thought of
until last week is that there may need to be multiple Extended ROMs.  An
Extended ROM can only be approximately 256K in size (65535 quadlets of
data).  What if someone were to create 10 200K icon descriptors?  The
Extended ROM size also needs to be a multiple of the max_ROM of the
local node and aligned on a max_ROM boundary.

On Mon, 2003-06-30 at 01:23, Francois Retief wrote:
> Hello Steve,
> 
> I tested the csr1212 code this weekend.   Attached to the email are the 
> changes that I have made.  Here is some couple of comments:
> 
> 1) IEEE 1212 uses unsigned offsets.  The implication is that one cannot point 
> to address lower that 0xFFFFF0000400.  The allocate_addr_range() has to 
> return an address in the CSR range.  It also has implications in how the 
> layout list is created. 
> 
> 2) I had to split the image generation function into 5 phases: 
> - The first phase create the layout list.  Entries are moved to the tail of 
> the list each time they are referenced.   Here we also calculate the number 
> of entries in each directory. 
> - The second phase calculate the ConfigROM sizes.  
> - The third phase allocate the extend ROM memory and address range.
> - The forth phase assign absolute addresses to each leaf and directory.
> - The fifth phase build the actual ROM.

I'm trying to keep the image generation to 2 phases:
1. Arrange directories and leaves in an appropriate order and assign
offsets relative to 0xffff f000 0000.  Allocate Extended ROM regions as
needed.
2. Place data into image buffers (offsets converted to proper relative
offsets).

Calculating the total Config ROM size before adding Extended ROM entries
can cause problems.  Knowing that an Extended ROM leaf is finite in size
and there can be multiple Extended ROM leaves, it becomes significantly
more difficult to predict how many and what size to make the Extended
ROM leaves.

The approach I'm taking, actually does not even attempt to predict what
size and how many Extended ROM leaves are needed.

> 
> 3) All the different macros make it very difficult to follow what the code is 
> doing.  (to me anyway ;-)

Personally, I agree.  However, bit field structures, while generally
easier to read, tend to get confusing when dealing with a mixed-endian
environment.

> 
> 
> Summary of changes in patch:
> o Replaced printk with PRINT. Userspace uses printf and kernel uses printk.
> o Fixed csr1212_new_leaf to handle data lengths smaller than 4.

I'm changing the len_to_quadlets() macro to deal with this.

> o Fixed copy bug in csr1212_new_keyword_leaf.

Thanks.

> o Created two helper functions for csr1212_generate_image.
> o Major modifications to csr1212_generate_image.  
>   - The function now creates a correct(?) ConfigROM image.  
>   - Associated keyvals works.
>   - Added support for extended immediates/leafs/directories.
>   - Extended config ROM generation works.  An ExtendedROM leaf entry is 
>     made in the root directory that points to the extended config ROM.

> o Added a function to create extended immediate and leaf entries. 
> o Added a function to create modifiable descriptor leafs.
I'll incorporate those into the code base.


Thanks for your help.
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




