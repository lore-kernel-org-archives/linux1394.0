From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Root node
Message-ID: <20030807134825.GB17715@localhost>
References: <20030807094552.GA17715@localhost> <1060263068.8361.11.camel@dan>
Mime-Version: 1.0
In-Reply-To: <1060263068.8361.11.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 06:49:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Dan Dennedy (dan@dennedy.org):

> It was removed because it was just a hack anyway. Root selection should
> be working very reliable now as of Rev 967. There were other times when
> the module param was removed when it was not working well. Please let us
> know if you are already using Rev 967 or later.

Actually I am using a plain 2.4.21 kernel. It states $Rev: 896$

But maybe I want to provide some software to customers some time - so I 
would be happy if updating to something else than a 2.4.21 kernel is possible.


> 
> > Is there a way to tweak ohci1394 to get a better handling of the root node? 
> 
> For my libdc1394 applications, I have added a root check inspired by
> OpenH.323/pwlib's libdc1394 support. However, I took it one step
> further, by looping X retry times and issuing a bus reset. It has been
> working rather well. This routine assumes you are only interested in the
> first camera found:

I think I will have to write something similar. But it should work in a way 
that I am going to detect whether the root node is IRM capable and doing 
a reset with the force_root flag set.

You do not do anything to become root but a reset in your code. Does this change 
anything? If I issue a reset with gscanbus, nothing happens to the topology.

 -Arne



