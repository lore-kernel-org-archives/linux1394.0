Subject: Re: Multiple ISO related ?s
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <3DD55953.3080903@keyww.com>
References: <3DD55953.3080903@keyww.com>
Message-Id: <1037396615.5035.56.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 15 13:52:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@keyww.com>
Cc: Linux1394 <linux1394-devel@lists.sourceforge.net>

On Fri, 2002-11-15 at 15:30, Travis Griggs wrote:
> little changes here and there... I find myself wanting to know what's 
> changed in the main repository. With cvs, I would have done a 'cvs -n 
> up'. How does one do the equivalent with svn? Is there a debian package 
> for svn? I just used the prebuilt binary.

I use the svn log and diff commands before doing an update.
Yes, there are debian packages for svn: subversion-tools-snapshot.
 
> 2) This whole contexts/channels thing is just confusing me. I'm reading 
> the spec and can't seem to disambiguate some of the statements it makes. 
> Is it true that there are at *least* 2 DMA controllers on a OHCI 
> firewire card, one dedicated to ISO xmit, and the other dedicated to ISO 
> receive? Furthermore, that those controllers must support at a minimum 4 
> DMA channels, also called contexts, and not to be confused with 1394 iso 
> channels? And that while 4 is the minimum, it could have as many as 32 per?

You have it mostly correct. There are async and selfid DMA contexts as
well. DMA contexts have nothing to do with iso channels. It's just
easier to program the iso DMAs for single channel operation instead of
multiplexing. Besides there's only so much you can expect to transmit or
receive due to bandwidth, disk, and other IO constraints.
 
> 6) This whole process has been incredibly unstable. I have frequently 
> found that the kernel would not shut down properly or header files in 
> buffer had toasted contents, as if DMA controllers had gone amuck. Is 
> this kind of thing to be expected when experimenting with this stuff? 

Yes.

> I've also noted that quite often, pulling cables, plugging them back in, 
> can hang the system high-n-dry.

I have seen a condition where taking a device offline that was root
makes libraw1394 report 0 nodes available. However, in Kino, we have
been quite successful at recovering from bus resets. We can rediscover
the nodeid of a selected AV/C device and keep iso flowing. I must admit
that I have not been extremely harsh though, and others have certainly
complained of bus reset handling.
 
> 7) libraw in general. I'm coming at this last point from a very naive 
> novice point of view, so please don't anyone get offended. I've read the 
> why and all, but I guess I'm just not convinced yet. Who really uses 
> libraw in general? It seems like that anything meaningful that gets 

It's used a lot by the libavc1394 (includes librom1394 and libplug1394)
and libdc1394 projects. All dv capture until recently was performed
through libraw1394, and capturing from digital camera is possible as
well although not preferred. The mentioned libs use it for all sorts of
control and management functionality. So, it is an extremely important
lib.

libavc1394 includes libplug1394 in CVS, which you will find useful for
simultaneous transmission or reception over multiple channels because
you need to set the "plugs" (defined in IEC 61883-1) of a device to tell
it what channel to use. Of course, everything can be done in kernel
code, but I find it easier to do from userspace. As you have seen,
stabilising kernel code can be tricky, difficult, and sometimes
dangerous to your filesystem.

> done, gets its own driver thing (dv1394, eth1394, sbp2, amdtp, 
> video1394). Am I correct in observing that most of these use either one 

sbp2 and eth1394 are special because they are middleware modules to scsi
and networking. dv1394, mpeg1394, and amdtp can all be replaced using
clean, stable rawiso code, and a lib, which is Dan Maas' plan that I 
backup. Perhaps, we need to port the dv1394 driver to rawiso since it is
getting actual usage. I am not sure about the state of video1394, but it
is the most heavily used of the modules you mention.

> aspect of 1394 or the other (either ISO or Asynch), rarely both? I find 
> myself just wishing I could open a handle on /dev/iso1394_2 (or 
> something like that), and then rip IOCTLs at it. As it is now, I have to 
> wade thru a number of layers to figure out where my code might be going 
> awry. And it seems that whatever one does, ohci1394.c gets touched, so 
> I'm not sure how successful we have been at "isolating" that part.

Interesting because I work in many areas and multiple levels, and I very
rarely have the need to modify or trace through ohci1394.c. Or, are you
simply referring to the pre-rawiso state where drivers directly access
ohci1394?

I certainly would not want to have to directly access raw1394 ioctl in
my applications everytime I need to read a node's configROM, control a
digital camera, control an AV/C device, set an iPCR plug, etc. There are
numerous specifications for these things that need to be implemented in
libs outside of the apps to keep them isolated, stable, and correct for
all applications. Yes, it is many layers, but you work from the bottom
up making sure each layer works correct. Simple test programs are
important, which you can find in all of the libs mentioned here.
Certainly, more test programs would be useful. There are a few
experimental utilities, simpler than full apps, that I have written to
test ideas before rolling them into an app.





