Subject: Re: Arrggghhh!
From: "Tony A. Lambley" <tal@vextech.net>
In-Reply-To: <1056722454.22429.46.camel@dan>
References: <1056675655.729.26.camel@lappy2.localdomain>
	 <1056722454.22429.46.camel@dan>
Message-Id: <1056724747.711.10.camel@lappy2.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jun 27 07:43:09 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Hi Dan, 

I don't see any errors or the message you mentioned in dmesg, these look
normal to me:

raw1394: /dev/raw1394 device initialized
ohci1394: $Rev: 896 $ Ben Collins <bcollins@debian.org>
PCI: Found IRQ 11 for device 02:04.0
PCI: Sharing IRQ 11 with 02:0a.0
ohci1394_0: OHCI-1394 1.1 (PCI): IRQ=[11]  MMIO=[e8204000-e82047ff]  Max
Packet=[2048]
ieee1394: Host added: Node[00:1023]  GUID[00000000001e08f4]  [Linux
OHCI-1394]
raw1394: /dev/raw1394 device initialized
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices



I've just tried a plain 2.4.21 + the tarball from
http://www.linux1394.org/viewcvs/branches/linux-2.4/ replacing
drivers/ieee1394, and have the same problem. With gscanbus up and
running, switching on either the camera or dvd burner, I get lots of
these:

Error while reading from IEEE1394: : Resource temporarily unavailable

When the device is turned off, the messages stop.

The error comes from gscanbus's raw1394util.c coooked1394_read(). And
now I have no idea what to try next :(

Regards,
Tony

On Fri, 2003-06-27 at 10:00, Dan Dennedy wrote: 
> On Thu, 2003-06-26 at 21:00, tal wrote:
> > Two weeks ago I had no problems capturing from a camera, and using a dvd
> > burner. Not now though. E.g. Kino tells me there's no camera attached,
> > or it's powered off. Going back to basics with gscanbus I get:
> 
> > Reading the archives implies I should be using a later kernel. Well, I
> > was on 2.4.21 with the preempt patch. In desperation I've resorted to a
> > vanilla 2.4.21. Same results. I've also tried a few -pre and -rc patches
> > on 2.4.20. Still no joy.
> > 
> 
> Recent versions are not working correctly with my DV camera. The DV
> camera tries to become root (it is cycle master capable), but linux1394
> nodemgr sees that it is not fully IRM, and it issues a bus reset from
> which it loops and never recovers. I'll have to test this again when I
> get a chance and see what can be done. Maybe the same thing is
> happenning for you. This results in an error in dmesg of "The root node
> is not cycle master capable" Another developer submitted a patch to our
> Subversion 3 days ago that affects this piece of code; so I definitely
> need to retest.
> 
> 
> 
> 
> 
> 



