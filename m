Message-ID: <67BDC44EE870F04183CA36084D53EA9B118BBB14@fl51m01a.space.honeywell.com>
From: "Satinoff, Brianna (FL51)" <Brianna.Satinoff@honeywell.com>
Subject: RE: Help with raw1394 isoch receive
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Jul 29 07:00:18 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@key.net>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Thanks for all your help. Now I know the problem isn't just with my
software: I compiled and ran your programs howdysend and howdyget, and they
both printed the message "Inappropriate ioctl for device." What could that
mean?

To answer your questions, I just downloaded the raw1394 package from
linux1394.org last week. Also, the Mindready 1394 card isn't connected with
the HP computer - it's what the HP computer and its 1394 card are trying to
communicate with. The 1394 card in the HP computer was built into it; I
don't see any information about the type of card.

And yes, I'm pretty sure the VxWorks device is sending isoch data - it's a
driver that another company wrote, that we're just porting to another OS and
doing some other things with. 

So...what should I try next?

Thanks,
Brianna Satinoff :-) 



