Subject: Re: Root node
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <1060266341.8361.47.camel@dan>
References: <20030807094552.GA17715@localhost>
	 <1060263068.8361.11.camel@dan>  <20030807134825.GB17715@localhost>
	 <1060266341.8361.47.camel@dan>
Message-Id: <1060272650.8361.129.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 09:12:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-08-07 at 10:25, Dan Dennedy wrote:
> On Thu, 2003-08-07 at 09:48, Arne Caspari wrote:
> 
> > I think I will have to write something similar. But it should work in a way 
> > that I am going to detect whether the root node is IRM capable and doing 
> > a reset with the force_root flag set.
> > 
> > You do not do anything to become root but a reset in your code. Does this change 
> > anything? If I issue a reset with gscanbus, nothing happens to the topology.
> 
> My approach was based upon the discovery for myself and reported by
> others that a bus reset or two in gscanbus fixed the topology. I like
> your approach better, and this is basically what nodemgr in Rev 967 does
> anyway. However, it would be nice to have a good user space solution for
> older kernels. When you have your solution working, can you share it? 
> 
I should not have said "older kernels" since it will require a fairly
recent raw1394 and libraw1394 with the function to send a phy packet.
Only kernel 2.4.21 is a general release with this capability and the
recently release libraw1394 0.10.0.






