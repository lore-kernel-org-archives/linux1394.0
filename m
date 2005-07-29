In-Reply-To: <67BDC44EE870F04183CA36084D53EA9B118BBB14@fl51m01a.space.honeywell.com>
References: <67BDC44EE870F04183CA36084D53EA9B118BBB14@fl51m01a.space.honeywell.com>
Mime-Version: 1.0 (Apple Message framework v622)
Message-Id: <b65a70f79fd3fd1c417b1d78e7adf444@key.net>
From: Travis Griggs <tgriggs@key.net>
Subject: Re: Help with raw1394 isoch receive
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 29 16:24:55 2005
Content-Type: text/plain;
	charset="US-ASCII";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Satinoff, Brianna (FL51)" <Brianna.Satinoff@honeywell.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Jul 29, 2005, at 6:59, Satinoff, Brianna (FL51) wrote:

> Thanks for all your help. Now I know the problem isn't just with my
> software: I compiled and ran your programs howdysend and howdyget, and 
> they
> both printed the message "Inappropriate ioctl for device." What could 
> that
> mean?
>
> To answer your questions, I just downloaded the raw1394 package from
> linux1394.org last week. Also, the Mindready 1394 card isn't connected 
> with
> the HP computer - it's what the HP computer and its 1394 card are 
> trying to
> communicate with. The 1394 card in the HP computer was built into it; I
> don't see any information about the type of card.
>
> And yes, I'm pretty sure the VxWorks device is sending isoch data - 
> it's a
> driver that another company wrote, that we're just porting to another 
> OS and
> doing some other things with.
>
> So...what should I try next?
>

Jump to a recent 2.6.x kernel. Go to Staples/BestBuy/etc, and snag an 
off the shelf ohci PCI card and slap that in your computer (now you'll 
have two "ports").

--
Travis Griggs
Objologist
One man's blue plane is another man's pink plane.


-----------------------------------------
DISCLAIMER: This email is bound by the terms and conditions described
at
http://www.key.net/disclaimer.htm




