From: Kohei Ogura <koh39@sfc.wide.ad.jp>
Message-ID: <20030805194054087818.GyazMail.koh39@sfc.wide.ad.jp>
In-Reply-To: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
References: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
Subject: Re: How to dump AV/C commands??
Mime-Version: 1.0 (GMessage framework 0.9.9.9.3)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug  5 03:42:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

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



