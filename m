From: Matthew Spencer <mxs@adv.sonybpe.com>
Subject: Re: 1394 on 32 bit architectures
In-Reply-To: <20021022122400.GO536@phunnypharm.org>
Message-ID: <Pine.LNX.4.44.0210221345440.2021-100000@jeckle.adv>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Oct 22 05:48:05 2002
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

The arm architecture has no native capability for 64 bit registers 
(sizeof(unsigned long long) will return 4) so all 64 bit operations are 
losing their to 32 bits (thus all of the highlevel address space code is 
not working properly).

I am looking into removing the need to 64 bit registers for 32 bit 
architectures in a way that can easily be merged into the head of the 1394 
repository, this will be needed for arm architectures to work with the 
current 1394 drivers.  Who should I be talking to in order to get these 
patches merged with the head?

Regards,


On Tue, 22 Oct 2002, Ben Collins wrote:

> On Tue, Oct 22, 2002 at 12:01:00PM +0100, Matthew Spencer wrote:
> > 
> > Just a quick question,
> > Do the 1394 drivers work on architectures without 64 bit registers?  I 
> > have noticed liberal usage of u64 types throughout the code so does this 
> > mean that there will be large changes required to get the drivers working 
> > on 32 bit architectures?
> > 
> > For your information, I am attempting to get them working on an arm 
> > architecture (with full PCI/DMA capabilities) with little luck at present.
> 
> Currently I know that the stack works on i386 (32bit), PowerPC(32bit)
> and UltraSPARC (64bit).
> 
> 64bit data types do not imply a 64bit processor. 32bit machines can
> handle 64bit datatypes just fine, because the compiler handles the logic
> behind the math.
> 
> Let me know how your arm work goes. The fact is, our drivers are pretty
> portable (with the exception of video1394, because it uses virt_to_bus).
> Not only between 32bit/64bit, but also between big-endian and
> little-endian (I do 90% of my testing on UltraSPARC).
> 
> 

-- 
-----------------------------------------------------
Matthew Spencer       matthew.spencer@adv.sonybpe.com
Sony BPRL                         Tel:+44 1256 483394



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



