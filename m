Subject: Re: Hanging on dc1394_dma_multi_capture
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <Pine.LNX.4.56.0308191339130.10778@nemesis.cs.yorku.ca>
References: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca>
	 <1060891904.23297.192.camel@dan>
	 <Pine.LNX.4.56.0308180844020.1517@nemesis.cs.yorku.ca>
	 <Pine.LNX.4.56.0308180926360.1475@nemesis.cs.yorku.ca>
	 <1061299913.31347.12.camel@dan>
	 <Pine.LNX.4.56.0308191339130.10778@nemesis.cs.yorku.ca>
Message-Id: <1061314817.31626.3.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 19 10:56:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andrew Hogue <hogue@cs.yorku.ca>
Cc: linux1394-devel@lists.sourceforge.net, libdc1394-devel <libdc1394-devel@lists.sourceforge.net>

On Tue, 2003-08-19 at 13:41, Andrew Hogue wrote:
> Hi,
> 
> > Just the obvious... is your root node cycle master capable?
> 
> I just checked using gscanbus and it shows the root node as being my
> camera.  However, obviously the camera is not cycle master capable... thus
> nothing works... is there a fix for this since the attempt_root=1 option
> isn't used anymore... ?  Also, simply performing a bus reset doesn't
> change the configuration of the bus...

I was going to suggest issuing a bus reset in gscanbus. You could try
resetting a few times. The solution is to use a subversion version of
ieee1394 as the fix is newer than any released kernel. 





