From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: raw1394 bandwidth allocation
Message-ID: <20040128132302.GB11640@localhost>
Reply-To: linux1394 devel <linux1394-devel@lists.sourceforge.net>
References: <20040128095808.GA8625@localhost> <20040128131255.4303A20A@frontend3.messagingengine.com>
Mime-Version: 1.0
In-Reply-To: <20040128131255.4303A20A@frontend3.messagingengine.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 14:15:36 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Leon Woestenberg (like2wise@mailcan.com):

> Hello Arne,
> 
> > Any comments are welcome - I would be going to implement code for
> > bandwidth allocation into raw1394 if 
> > there are no reasons against. 
> >
> In your implementation, is it possible to allocate bandwidth beforehand
> without really opening a fd?

It uses libraw1394 to do so. It makes a simple compare and swap operation on the 
resource registers of the IRM. 

 -Arne



