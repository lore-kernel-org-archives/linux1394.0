Message-ID: <3DD55953.3080903@keyww.com>
From: Travis Griggs <tgriggs@keyww.com>
MIME-Version: 1.0
Subject: Multiple ISO related ?s
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 12:31:02 2002
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

I've been chugging away at trying to be able to send/recieve 4 iso 
channels. Thanks very much to Dan Maas for work done on this, and hints 
about how to attempt this. Thanks to any and all who can shed any light 
on any of the following.

1) SVN. Maybe off topic, but I gotta ask somewhere. I thought I'd get 
more integrated, so it would be easier to keep up to date, and make my 
changes at the same time. So I replaced my ieee1394 directory in my 
kernel tree with one checked out. And now of course I'm been making 
little changes here and there... I find myself wanting to know what's 
changed in the main repository. With cvs, I would have done a 'cvs -n 
up'. How does one do the equivalent with svn? Is there a debian package 
for svn? I just used the prebuilt binary.

2) This whole contexts/channels thing is just confusing me. I'm reading 
the spec and can't seem to disambiguate some of the statements it makes. 
Is it true that there are at *least* 2 DMA controllers on a OHCI 
firewire card, one dedicated to ISO xmit, and the other dedicated to ISO 
receive? Furthermore, that those controllers must support at a minimum 4 
DMA channels, also called contexts, and not to be confused with 1394 iso 
channels? And that while 4 is the minimum, it could have as many as 32 per?

3) The PCI probe function, when does it get called? We saw that there 
were printk messages in there indicating how many of each kinds of DMA 
contexts are to be had. Turns out, the card I'm using lists 4 recieve 
and 8 transmit. If I include the modules in my /etc/modules file though, 
a grep on /var/log/kern.log shows nothing. If I manually modprobe the 3 
modules in by hand though (either after having rmmod'ed, are just 
without them initially loaded), then I get the output found in the PCI 
probe function and was able to determine the number of contexts per 
xmit/recv available.

4) What is the plan for the old ISO api? Is it to be eventually removed? 
I hope so, having to figure which driver functions belong to which is 
kind of a pain. Of course, this is basically a greenie driver hacker 
whining that it's hard. :)

5) At Dan's suggestion, I'm trying to remove the original API's stealing 
of one of the contexts, so that I can recieve 4. I have succeeded in 
partial, but now things don't run. Basically I commented out the 
allocation of a single ir/it contexts found in the ohci1394_pci_probe() 
function (ohci1394.c), lines 2824 thru 2838. And I've also commented out 
the invokation of initialize_dma_rcv_ctx() and  initialize_dma_trm_ctx() 
(lines 549-553) in the ohci_initialize() function. If I don't remove 
these, then I get a core dump. So, now, I'm able to allocate all 4 
receive channels. But I think I've also clobbered something important, 
something that the old API was getting initialized and the new is not. 
Because, now transmission doesn't keep going. It'll clear a single ring 
buffer (I think), and then pause indefinitely. Any ideas?

6) This whole process has been incredibly unstable. I have frequently 
found that the kernel would not shut down properly or header files in 
buffer had toasted contents, as if DMA controllers had gone amuck. Is 
this kind of thing to be expected when experimenting with this stuff? 
I've also noted that quite often, pulling cables, plugging them back in, 
can hang the system high-n-dry.

7) libraw in general. I'm coming at this last point from a very naive 
novice point of view, so please don't anyone get offended. I've read the 
why and all, but I guess I'm just not convinced yet. Who really uses 
libraw in general? It seems like that anything meaningful that gets 
done, gets its own driver thing (dv1394, eth1394, sbp2, amdtp, 
video1394). Am I correct in observing that most of these use either one 
aspect of 1394 or the other (either ISO or Asynch), rarely both? I find 
myself just wishing I could open a handle on /dev/iso1394_2 (or 
something like that), and then rip IOCTLs at it. As it is now, I have to 
wade thru a number of layers to figure out where my code might be going 
awry. And it seems that whatever one does, ohci1394.c gets touched, so 
I'm not sure how successful we have been at "isolating" that part.

-- 
Travis Griggs
Key Technology
One Man's Pink Plane is Another Man's Blue Plane




