Message-ID: <3F4A3445.9090300@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: Re: csr1212 and updating the config rom from user space
References: <1059500775.6711.1347.camel@stevek.acms.com>	 <3F46333C.7000908@ict.tuwien.ac.at> <1061575677.6662.221.camel@stevek.acms.com>
In-Reply-To: <1061575677.6662.221.camel@stevek.acms.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Aug 25 21:15:41 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Steve Kinneberg wrote:
> Actually, the reason for parsing the entire sub-tree is that the entire
> ConfigROM is maintained in the nodes of a tree rather than a flat array
> of quadlets.  The ConfigROM as read by remote nodes is just an image
> that is an output of the internal tree representation.  By parsing the
> image passed from user space back into a tree allows the kernel code to
> handle the nodes from user space in the same manner as nodes created
> inside the kernel.

OK. So unfortunately some work is done twice: The application generates
an image of its subtree, calculates CRCs a.s.o. Then the kernel breaks
it into its internal representation and then does the same again.

> I used the term "tree" and "sub-tree" because CSR1212 used the term
> tree.  Also, I tended to think of the ConfigROM as being similar to a
> filesystem's directory tree in some respects.  A unit directory that is
> reference by both the root directory and one or more instance
> directories could be thought of as being analogous to a filesystem
> directory hard-linked to multiple parent directories.  Directed acyclic
> graph would probably be a more precise description, however.

Exactly. It's no problem using the term "tree", als long as everybody 
keeps in mind, that in fact it is something more general here.

>>Furthermore I am not sure, whether there might be applications that need 
>>the possibility to add entries to existing directories (for example add 
>>a unit directory to an existing instance directory). But if we define an 
>>interface allowing to manipulate arbitrary directories, things get 
>>really complicated.
> 
> 
> I've thought a little bit about that as well.  And yes, it does make
> things complicated.  I decided not to support user space manipulating
> arbitrary directories for that reason and because I didn't see a need
> for user space applications to manipulate parts of the tree that it is
> not concerned with.  For the most part, a user space application will
> want to add unit/instance directories to advertise capabilities that
> they provide.  All the information that they are concerned with is in
> their unit/instance directories.  The only exception that I see to that
> is possibly adding a keyword to or removing a keyword from a keyword
> leaf located in the root directory.  If that is the case, I think a
> separate interface could be made for that.

I am not sure, if we could find other exceptions. The main question is: 
If a device has some feature, let's assume printer capabilities. And 
let's assume there are two different protocols (software interfaces) to 
control a printer via IEEE 1394. If somebody writes a user space 
application to control the printer, will there be one application 
supporting both protocols or will there be two programs, one supporting 
protocol A and one supporting protocol B.
I think, it could be possible, that one application (supporting protocol 
A) starts. I t will look for a printer instance directory. It will not 
find one and add a new printer instance directory containing a unit 
dirctory for protocol A. Then the second application is started. It will 
find the instance directory and try to add a unit directory for protocol B.
I think, it is reasonable to have two separate programs. An analogue 
example: To export file systems over TCP networks we have several 
separate servers: smbd, nfsd etc. There is no single fs-over-tcp-daemon. 
So the situation here might be similar.

> Unfortunately, just about every
> FireWire device will only support quadlet read requests to the ConfigROM
> area.

So people should use pcilynx cards instead of ohci, and this problem 
would disappear ;-)


>>BTW. I am not sure, if we have to remove the old update_config_rom 
>>function. We could retain it for compatibility reasons and mark it as 
>>deprecated. We should just make clear in the documentation that the 
>>modifications will be lost, after someone calls the new function.
> 
> 
> It is impossible to combine the old interface with the new
> structure/interface.  The new method allows different modules direct
> control over their sub-trees.  For example, eth1394 will keep a pointer
> to the unit directory that it created.  If the old API is kept around,
> how would the tree from the old API be reconciled with the internally
> maintained tree.  Would the internally maintained tree simply be hidden
> and eth1394's changes would not be reflected in the tree supplied by the
> old API? Or would the internal tree be replaced by one parsed from the
> old API and eth1394 now has invalid pointers.

I had no look at your code yet, but I think your code will generate a 
new image of the config ROM after a module modified something in their 
subtree. So if we keep the old API, then a call of update_config_rom 
will overwrite this image. If a module modifies its tree (which usually 
happens after module loading/unloading, with exception of raw1394), then 
of course your code will again create a new image from your internal 
tree representation. In this case the modifications done by the old API 
will be lost.

I know, that this is not very clean. But for now it would keep old 
applications modifying the config ROM via libraw1394 working (as long as 
they do not load/unload 1394 modules while the application is running).

Manfred




