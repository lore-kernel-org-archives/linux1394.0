From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: 1394 on 32 bit architectures
In-Reply-To: <20021022130843.GQ536@phunnypharm.org>
Message-ID: <Pine.LNX.4.44.0210221437250.2021-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 06:46:08 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

Sorry if I seem to have caused offence.

I've done a little more experimenting now, and my initial assumption was
incorrect, sizeof(ULL) does indeed return 8.  The assumption came when I 
saw the output from the proc fs showing the GUID of the node I just 
inserted.  It only showed 0's in the top 32 bits.  This would appear to be 
a problem with the formatted output code.  A quick test of the 64 bit 
arithmetic comes back with the correct results.

Regards,

Mat


On Tue, 22 Oct 2002, Ben Collins wrote:

> On Tue, Oct 22, 2002 at 01:49:53PM +0100, Matthew Spencer wrote:
> > 
> > The arm architecture has no native capability for 64 bit registers 
> > (sizeof(unsigned long long) will return 4) so all 64 bit operations are 
> > losing their to 32 bits (thus all of the highlevel address space code is 
> > not working properly).
> 
> (base)bcollins@debussy:~$ cat sizeof.c
> int main() { printf("%d\n", sizeof(unsigned long long)); }
> (base)bcollins@debussy:~$ ./sizeof
> 8
> (base)bcollins@debussy:~$ uname -m
> armv4l
> 
> How the hell do you have a working sysytem where long long is not
> 64bits? It's 64bits on everything that I know of, including i386, PPC,
> mips, m68k(and if m68k can do it, anyone can), and of course on all the
> 64bit platforms.
> 
> > I am looking into removing the need to 64 bit registers for 32 bit 
> > architectures in a way that can easily be merged into the head of the 1394 
> > repository, this will be needed for arm architectures to work with the 
> > current 1394 drivers.  Who should I be talking to in order to get these 
> > patches merged with the head?
> 
> Look. This sounds like a problem in your compiler or your system. It's
> not a bug in linux1394. Besides, we are making use mostly of u64, which
> should be defined on your system to a 64bit data type. I don't care if
> it's a long long or a "really freaking long", so long as it is 64bits.
> 
> What architecture of arm are you running that has this problem? Is it
> even running Linux? I can't see Linux running on anything that doesn't
> support a 64bit data type.
> 
> And as for who you should be talking to, that person is me.  I've done a
> lot of porting between architectures, especially within the linux1394
> project. What you are talking about is not something that needs to be
> addressed here.
> 
> If the issue here is that you are working on an emebedded system, and
> are using a proprietary compiler, I cannot help you. I also wont be
> putting hacks into the code for brain dead compilers.
> 
> 



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



