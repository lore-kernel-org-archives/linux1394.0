From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: iso receive setup
Message-ID: <20030712195034.GA14301@localhost>
References: <20030711115702.GA2309@localhost> <1057953089.12142.1.camel@dan>
Mime-Version: 1.0
In-Reply-To: <1057953089.12142.1.camel@dan>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jul 12 12:52:11 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Arne Caspari <arnem@informatik.uni-bremen.de>, linux1394-devel@lists.sourceforge.net

Reply to the mail from Dan Dennedy (dan@dennedy.org):

> Are you sure that when you tried with the new "rawiso" and video1394
> that the root node was cycle master capable?
> 
> What kind of video device is it? We around here have experience with DV,
> MPEG2-TS, and Digital Camera. Is it not one of these?

No, it is not one of these. 

The device digitizes analog video and sends the data in an isochronous stream. 
The stream contains CIP headers, but they only contain a flag indicating whether 
an odd or even field of the video signal is transmitted. 

The packets are also of variable size. 

I'll check again for the root node, but I do not think this is the problem since 
it works with the old API. 

 -Arne







