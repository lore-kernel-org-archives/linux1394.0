Subject: Initialization Differences between Windows and Linux OHCI
From: Danilo Reinhardt <Danilo.Reinhardt@de.bosch.com>
Message-Id: <1087472872.5348.10.camel@HI260045.de.bosch.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 17 04:51:01 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 mailing list <linux1394-devel@lists.sourceforge.net>

Hello,

i've working on a IEEE1394 application based on the ohci1394 module. I
now run into a problem that is a little bit curious for me.

I've read a suggestion from someone (i do not remember the name or
topic) that suggest to boot first windows and after that does a soft
reboot (no real power off) and try it again.

Does anybody (maybe Ben Collins ;) )  has an idea what the windows
(texas instruments) ohci driver does and the linux driver dont. 

Ive read the datasheet and ohci spec, i did not found any register,
memory or little switch ;) that sounds like it should be initialized and
isn't initialized by the linux driver. 

And, and thats another fact, the ohci1394 module triggers a soft reset
on the ohci card, which should clear all registers to default... but
there must be anything that isnt reset.

I hope you understand what i mean. Is it magic or what ;)  Any
suggestions are really welcome and i thank in forward for it!

Bye Danilo





