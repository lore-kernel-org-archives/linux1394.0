Subject: Re: Root node
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <1060263068.8361.11.camel@dan>
References: <20030807094552.GA17715@localhost>
	 <1060263068.8361.11.camel@dan>
Message-Id: <1060270641.2451.215.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 08:39:03 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Arne Caspari <arnem@informatik.uni-bremen.de>, Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-08-07 at 06:31, Dan Dennedy wrote:
> On Thu, 2003-08-07 at 05:45, Arne Caspari wrote:
> > Hello!
> > 
> > I know there was some discussion about how the root node on the bus is determined. 
> > I spent some time trying different (DCAM) cameras with linux and always get the 
> > problem that the camera or a dump firewire hub are going to be the root node. 
> > 
> > I remember that some time ago, there was a parameter "attempt_root" for the 
> > ohci1394 module, but it seems to be disappeared. 
> 
> It was removed because it was just a hack anyway. Root selection should

It also, only affected root selection when a bus reset was initiated by
the host.  It had no affect on bus resets initiated by other nodes or
hot-plug events.


> be working very reliable now as of Rev 967. There were other times when
> the module param was removed when it was not working well. Please let us
> know if you are already using Rev 967 or later.

I recommend version 998 or later if you are running a big-endian
machine.  There was an endian problem with earlier versions of the PHY
Config packet stuff.

> 
> > Is there a way to tweak ohci1394 to get a better handling of the root node? 
> 
> For my libdc1394 applications, I have added a root check inspired by
> OpenH.323/pwlib's libdc1394 support. However, I took it one step
> further, by looping X retry times and issuing a bus reset. It has been

With the PHY config packet stuff and the code that checks the root
node's capabilities, this really shouldn't be necessary.  Could you add
some way of reporting how many times you need to issue a bus reset to
verify that this is still needed?






