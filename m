From: Kohei Ogura <koh39@sfc.wide.ad.jp>
Message-ID: <20030806161805908734.GyazMail.koh39@sfc.wide.ad.jp>
Subject: Re: How to dump AV/C commands??
Mime-Version: 1.0 (GMessage framework 0.9.9.9.3)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Aug  6 00:22:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

----- Begin forwarded message -----
From: Kohei Ogura <koh39@sfc.wide.ad.jp>
Date: Tue, 5 Aug 2003 19:40:54 +0900
To: linux1394-devel@lists.sourceforge.net
Subject: Re: How to dump AV/C commands??

Hi,
Everyone, thanks for the support.
And sorry for the late reply.

I also thought that the device uses AV/C Tuner commands, and I already 
have the specifications for it. And I found that the device uses vendor 
dependent commands so this doesn't work.

I didn't know that OHCI chips forbids the snooping mode.
So, does this mean that it is impossible to dump commands from Linux?
Hmm. I think we will need something for it.

I'll try bushound and wdmsniffer to capture it.

Regards,
Kohei




