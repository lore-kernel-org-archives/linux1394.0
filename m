Date: Fri, 10 Nov 2006 08:32:49 +0100
From: "Alexander Neundorf" <a.neundorf-work@gmx.net>
In-Reply-To: <1163114488.15732.7.camel@virgo.csail.mit.edu>
Message-ID: <20061110073249.307480@gmx.net>
MIME-Version: 1.0
References: <4551ECE4.2050003@s5r6.in-berlin.de>
	<1163048592.7847.16.camel@pisces.mit.edu>
	<59ad55d30611091409l36f922cdq87fe1206c3040f66@mail.gmail.com>
	<1163114488.15732.7.camel@virgo.csail.mit.edu>
Subject: Re: old-style isochronous interfaces of raw1394 and ohci1394
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: David Moore <dcm@MIT.EDU>, krh@bitplanet.net
Cc: stefanr@s5r6.in-berlin.de, libdc1394-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net, dan@dennedy.org

Hi,

Von: David Moore <dcm@MIT.EDU>

> On Thu, 2006-11-09 at 17:09 -0500, Kristian Høgsberg wrote:
...
> > Do you have a link to documentation for this API or could you describe
> > in more detail how you want it to work?  The problem with video1394 is
> > that it's ohci specific, but I agree that a generic iso API must allow
> > the user space application to set up reception and transmission to
> > automatically assemble and disassemble the video frames (or whatever
> > you're streaming).
> > 
> 
> Here are the docs for Apple's "NuDCL" interface:
> 
> http://developer.apple.com/documentation/Darwin/Reference/IOKit/IOFireWireLibIsoch/Classes/IOFireWireNuDCLPoolInterface/index.html
> 
> The basic idea is you allocate a data structure for each ISO packet and
> chain them together into a string of commands.  This serves as an
> abstract description of the DMA program which is then translated into an
> OHCI program (or whatever) by the kernel.

Actually I found the raw1394 iso API very easy to use and to work reliably (also the rest of the raw1394 API is uncomparable easier to use than the Apple firewire API). OTOH I often saw Macs crashing when receiving iso data, and I suspect this might be related to this DMA programs. I guess it's possible to mess things really up with these programs.
I also didn't notice a major performance hit through this additional copy operation (sure there must be one but it's still fast enough so that we don't have problems with it).

Bye
Alex

-- 
Der GMX SmartSurfer hilft bis zu 70% Ihrer Onlinekosten zu sparen! 
Ideal für Modem und ISDN: http://www.gmx.net/de/go/smartsurfer



