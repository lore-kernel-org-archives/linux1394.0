Message-ID: <20040202175435.56427.qmail@web40603.mail.yahoo.com>
From: Vladimir Avdonin <vldmrrr@yahoo.com>
Subject: libraw1394 AdressRangeMapping questions
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  2 09:55:11 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,

First, if anyone could suggest an example code using libraw arm I could figure
my questions from there.

Otherwise, I have the following questions. The raw1394 uses complete 64 bit
address when registering a range. That includes node address bits. Since after
bus reset node can change should the user code reallocate all address ranges?
It seems that the only way to do that currently is to unregister/register
ranges which is somewhat expensive as it involves kernel memory de/allocation.

Also, raw1394 allocates real kernel memory for mapped range read buffer. I was
going to map hardware registers and sram at fixed physical addresses onto
ieee1394 bus, so allocating memory in kernel is pure waste. Should I modify
raw1394 to provide for buffer-less address range? Or maybe there is a better
approach to do what I want using libraw?

Thanks.

Vladimir

__________________________________
Do you Yahoo!?
Yahoo! SiteBuilder - Free web site building tool. Try it!
http://webhosting.yahoo.com/ps/sb/



