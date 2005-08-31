Subject: Re: inquiry: GP2Lynx driver port from 2.4 to 2.6
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <200508311145.51069.linz@li-pro.net>
References: <200508311145.51069.linz@li-pro.net>
Message-Id: <1125538858.3495.23.camel@mightymouse>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug 31 18:40:04 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linz@li-pro.net
Cc: Linux 1394 Devel List <linux1394-devel@lists.sourceforge.net>

Hi Stephan,

On Wed, 2005-08-31 at 11:45 +0200, Stephan Linz wrote:
> Hello Steve,
> 
> my Name ist Stephan Linz and I'm a software developer in a small german 
> engineering consultant. Just I'm working in line with a special customer 
> project on porting your IEEE1394 driver gp2lynx.[ch] from Linux 2.4 to 2.6 
> target a XScale platform. The patch I've got is dated from March this year, 
> the content is dated from September last year. The patch comes from:
> 
> http://marc.theaimsgroup.com/?l=linux1394-devel&m=110977516121805&w=2
> 
> Now, I want to ask you directly because www.linux1394.org seems to be dead and 
> so I can't announce to the linux1394-devel mailing list.

The mailing list is still alive (I've cc'd it so anyone else can jump in
if they wish to).  It runs from sourceforge.net.  Just the website and
SVN repository is down.  I believe they are working out the details of
moving it to a different server.

> 
> 1) Is there any further development on this driver by you or anybody else?

I have not worked on it in over a year.  The version in that message is
probably the latest.

> 2) Knows you about a present port of your work to Linux 2.6?

I am not aware of anyone working on porting it to 2.6.

> 3) If not, what do you think are the main facts to do the port?

I'm digging into some rusty memory here, but I think the biggest
difference in the internal APIs between 2.4 and 2.6 is the dynamic
ConfigROM stuff, which that patch already includes.

You will have to change the 2.6 ieee1394 Makefile and Kconfig files.
The 2.6 makefile system is significantly different from the 2.4 makefile
system.

Another thing to keep in mind is that the gp2lynx driver uses the RawISO
API which, last I looked, uses the Linux kernel's DMA infrastructure.
The gp2lynx simulates the DMA writes and reads to and from the chip
manually as it lacks any real DMA.

Another thing that sticks out in my mind is that skb's are now used to
hold packet data.  I don't recall if this affects the hardware level
drivers or not.


> 
> Any hint are welcome. My last contact with Linux1394 was in 1999 (PCILynx 
> extensions for 1394a-PHY / RAM less working). So I think there were many many 
> changes in the linx1394 stack I should know.
> 
> Many many thanks in advance.

Enjoy,
Steve Kinneberg





