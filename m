From: Francois Retief <fgretief@sun.ac.za>
Subject: Re: Dynamic ConfigROM, new algorithm
References: <200306171023.51024.fgretief@sun.ac.za> <1055898934.6045.6984.camel@stevek>
In-Reply-To: <1055898934.6045.6984.camel@stevek>
MIME-Version: 1.0
Message-Id: <200306181957.29545.fgretief@sun.ac.za>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 18 10:58:22 2003
Content-Type: text/plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kinnebergsteve@acmsystems.com
Cc: linux1394-devel@lists.sourceforge.net

Hello Steve,

On Wednesday 18 June 2003 03:15, Steve wrote:
> Thanks for the code.  Coming up with test code for testing outside the
> kernel is a great idea.  I don't mean to make life frustrating for you,
> but if you grab the latest SVN version, you'll see that have a Config
> ROM image generator and parser that works a little different from yours
> (explanation below).  Admittedly, they could be cleaned up by putting
> some of the case statement code into helper functions.  If you're
> thinking of doing that, be forewarned that I'm still messing around with
> the CSR image generation and parsing functions.  They don't deal with
> confg rom entries that are located in units space properly yet.

I was trying to keep my code as kernel independent as possible, for use in an 
other embedded project. But I don't think it is going to work.  Anyway, I saw 
your changes in SVN only after I posted the code.  Have not looked at it yet 
(will do tonight). 

I have a bit of difficulty with keeping my SVN repo. up to date.  The svn 
client Ben supplies, does not work on my machines. Something about 
a name or service not known.  I will grab a fresh tarball from the viewcvs 
site tonight.

> I need to look a little more closely at your code, but one thing that
> does concern me with your approach to generating and parsing csr images
> is that you use recursion.  I know that recursion makes the task of
> descending into subdirectories easier, but recursion is generally a bad
> thing inside the kernel.  The stack space in the kernel is limited and
> unbounded recursion can be a serious problem.

I must admit, the recursion bothered me from the beginning, but I did not know 
how to do it otherwise.  I will study your code and see if I can make 
suggestions or improvements.  Will try to write a test program so that we can 
check the parser/generator outside the kernel.

> This could pose security issues considering that the interface to
> generate the config rom will be presented to user space, and especially
> with parsing since the parser will be handling config roms from external
> systems.
>
> Also, I'm not sure that your csr1212_search routine will be of
> significant use.  It is possible for a key id to appear multiple times
> in a directory.  One example is there can be multiple unit directories
> in a single instance directory (or in the root directory for that
> matter).  Another is that that there will typically be several
> descriptor leaves in a descriptor directory.  I think the best solution
> is for the user to manually traverse the contents of a directory rather
> than trying to look for a specific item with a search function.

Maybe we should replace it with a csr1212_foreach_keyval macro.  That way we 
encapsulate the struct dnode inside the csr1212 architecture and leave the 
user to only work with struct csr1212_keyval.

> Something that needs to be considered, that I've ignored for too long,
> is how to expose this interface and data structure to user space via
> raw1394.  The raw1394 driver should provide a translation between the
> internal kernel data structure and the user space representation.

Should the CSR1394 not have it's own userspace library?  Instead of using 
libraw1394, we can use a libcsr1212.  This way we can keep it bus independent 
(CSR can be used by other busses as well).   If we have remote nodes in 
csr1212, we should also keep it bus independent by using a EUI value instead 
of a node ID.  Each tree already has a EUI in the bus_info block.  The EUI 
can then be used in raw1394 to access the actual node.

> Perhaps assigning a unique id to each keyval (implementation note: the
> keyval's address could be used as the id) and having libraw1394/raw1394
> use that as a reference to each keyval.  When a directory is read, a
> list of keyval ids would be returned and then the application can
> traverse each keyval in the list to get what it is.
>
> While nodemgr is an obvious candidate for using config rom trees
> generated from parsing in side the kernel, gscanbus, in user space,
> could also make use of parsed out config rom trees as well.
>
> User space also needs to be able to add and remove entries to/from the
> tree as well.

That is a must, especially for userspace servers that implement IEEE 1394 
services.  Something like a AV/C target that need to add a unit directory.  I 
am thinking here more of an embedded device than a normal PC.  

Cheers
  Francois Retief

-- 
Francois Retief
Tel. (021) 808-4472
http://www.esl.ee.sun.ac.za
ESL, Dept. E&E Engineering
Stellenbosch University




