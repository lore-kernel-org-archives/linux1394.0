Message-ID: <41BD4AAA.1050806@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: linux1394 patches merged
References: <1102556231.3714.14.camel@kino.dennedy.org>	 <41B94A27.2010801@informatik.uni-bremen.de> <1102878505.13515.24.camel@kino.dennedy.org>
In-Reply-To: <1102878505.13515.24.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 12 23:55:02 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Dan Dennedy wrote:

> What are you using for isochronous comms? Are you access the DMA
> contexts directly, which is something we are trying to avoid now, or
> making use of the highlevel iso API?

Currently, I am using the highlevel. But my goal was to not use the 
highlevel API since it does not seem to provide the functionality required.

I was not able to find out how to set up an isochronous receive in 
buffer-fill-mode, dropping the iso headers to user provided buffers 
using the highlevel. I think this functionality is just not there :-(

In the future, it might be required to do a buffer-fill DMA transaction 
that looks like the following:
- Synch on SY
- Capture x bytes to a user provided buffer, dropping ISO headers
- Capture y bytes to a driver provided buffer, dropping ISO headers
- Wait for next SY

How would you do this using the highlevel API?

  /Arne



