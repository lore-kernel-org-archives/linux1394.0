Message-ID: <482DDAA4.1030507@s5r6.in-berlin.de>
Date: Fri, 16 May 2008 21:04:04 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [patch] try #2: prevent userspace from accessing shut down devices
References: <20080516151523.GA25026@redhat.com>
	<482DCF65.6060503@s5r6.in-berlin.de>
	<20080516182318.GA27282@redhat.com>
In-Reply-To: <20080516182318.GA27282@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> Do you want to mention that if the application with the open
> descriptor can guess the correct generation it can send requests to
> the wrong device, and get responses from it?  That's the most
> dangerous aspect of this bug, to my mind.

Hmm, right, that's something like a security issue and should be mentioned.

It is IMO not really an issue from the POV of correct function of 
userspace clients though.  To let this happen, the client has to 
maliciously advance the generation into the future, or it has to be 
grossly behind by something in the order of 250 generations.

Note though that your patch fixes only one of the conditions when this 
can happen:  When the device in question is in shutdown status.

There are still other (though much much narrower) time windows within 
which the fw_device.generation is less than the bus generation.

To fix this for good, we need to reject requests which come with a 
future generation.  Now how do we distinguish future generations from 
past generations? ... Well, we actually can simply fail any generation 
which is not == fw_device.generation, can't we?  If the client is behind 
the current generation, the request will be rejected in the lower layer 
anyway.  fw_device.generation is either the same as the bus generation 
or slightly behind the bus generation.  (It can only get far behind the 
bus generation if the device was shut down or if the hardware is doing 
something really bad.)
-- 
Stefan Richter
-=====-==--- -=-= =----
http://arcgraph.de/sr/



