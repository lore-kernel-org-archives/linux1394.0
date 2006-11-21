Message-ID: <4562B35C.7090807@s5r6.in-berlin.de>
Date: Tue, 21 Nov 2006 09:05:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: deadlock in "modprobe -r ohci1394" shortly after "modprobe
	ohci1394"
References: <Pine.LNX.4.44L0.0611201942270.30952-100000@netrider.rowland.org>
In-Reply-To: <Pine.LNX.4.44L0.0611201942270.30952-100000@netrider.rowland.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Alan Stern <stern@rowland.harvard.edu>
Cc: linux1394-devel@lists.sourceforge.net, Greg Kroah-Hartman <gregkh@suse.de>, linux-kernel@vger.kernel.org

Alan Stern wrote:
> The real issue here is the way ieee1394 sets up children of devices with
> no driver.  On the face of it that is quite illogical: If a device has no
> driver, then who can interrogate it to find out about its children?

Perhaps I should turn this dummy driver into an actual representation of
ieee1394 or ieee1394's nodemgr.

> USB faces a similar situation.  In a USB device, all the real work is 
> actually done by "interfaces".  So we set up a device structure for the 
> USB device itself, plus device structures for each of its interfaces.  The 
> parent structure is bound to a (more or less) dummy driver, which insures 
> that the child structures are deleted whenever it gets unbound.

I will eventually more thoroughly look at how USB and other subsystems
with device hierarchies do it.

> Still, maybe some compromise can be reached.  Perhaps Dmitry's idea, or 
> something like it, can be adopted.

Thanks for the input of both of you.
-- 
Stefan Richter
-=====-=-==- =-== =-=-=
http://arcgraph.de/sr/



