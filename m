Subject: Re: ieee1394 feature needed: overwrite SPLIT_TIMEOUT from userspace
From: Philipp Beyer <philipp.beyer@alliedvisiontec.com>
In-Reply-To: <tkrat.0ae1f576575bc02e@s5r6.in-berlin.de>
References: <1168602157.5074.4.camel@ahr-pbe-lx.avtnet.local>
	<tkrat.0ae1f576575bc02e@s5r6.in-berlin.de>
Date: Mon, 15 Jan 2007 14:21:11 +0100
Message-Id: <1168867271.5190.9.camel@ahr-pbe-lx.avtnet.local>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org


Thanks for your input. My post was based on the (wrong) idea that
the kernel already uses different timeout values per node.

Therefore, having read your answer, I have a different opinion about
how to solve this now.

About your suggestions:
Unfortunately sending an early response and using a secondary register
as indication for completed flash writes doesnt work. In short, the
device isn't able to process packets while writing to flash and an early
answer followed by a period of non-responsiveness might lead to problems
on the windows side.

Also I dont like the idea of having such a big timeout for every bus
transaction. In case of 'normal' operation the device runs fine with
a standard timeout value.



I will now try to work around this problem in userspace basically by
ignoring the timeout error. The correct transmission of the write 
request will already be confirmed by the acknowledge packet, after all.


Philipp Beyer





