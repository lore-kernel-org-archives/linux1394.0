Message-ID: <43880616.2080208@ai.sri.com>
From: Kurt Konolige <konolige@AI.SRI.COM>
MIME-Version: 1.0
Subject: Re: Hotplug, 1394, and security
References: <20051125213209.GZ20781@conscoop.ottawa.on.ca> <438786FD.2000106@ai.sri.com> <20051125225217.GA20781@conscoop.ottawa.on.ca>
In-Reply-To: <20051125225217.GA20781@conscoop.ottawa.on.ca>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 25 22:53:01 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jody McIntyre <scjody@modernduck.com>
Cc: Freebob-devel <freebob-devel@lists.sourceforge.net>, linux-hotplug-devel@lists.sourceforge.net, 1394 devel <linux1394-devel@lists.sourceforge.net>

Sorry, I should have been more clear.  Will libraw1394 access be 
restricted to root, as a default policy?  There are user programs that 
need access to libraw read/write, at least for DCAM-compliant devices.

Cheers --Kurt

Jody McIntyre wrote:
> On Fri, Nov 25, 2005 at 01:49:49PM -0800, Kurt Konolige wrote:
> 
>>Not sure I understand everything about this proposal, but in general 
>>DCAM video devices need access to raw1394 to read and write data to the 
>>device.  This is independent of the video1394 driver, which handles the 
>>ISO traffic.  Would this ability be preserved in libraw1394?
> 
> 
> Yes.
> 
> Jody
> 
> 
>>Cheers --Kurt
> 
> 



