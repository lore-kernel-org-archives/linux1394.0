Message-ID: <20040920053315.98177.qmail@web50701.mail.yahoo.com>
From: Yevgen Poltavets <silamantex@yahoo.com>
Subject: dc1394_dma_single_capture not return if camera unplugged (more!!!)
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Sep 19 22:34:03 2004
Content-Type: text/plain; charset=koi8-r
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello!
 
Sorry, I forget to add software spec:
Kernel 2.4.24, 2.4.27
libdc1394-0.9.5
libraw1394-0.10.1

Simple application for image fetching always hangs on call
dc1394_dma_single_capture if camera was unplugged.
 
I rewrite application for dc1394_dma_single_capture_poll.
 
In any case behavior of dc1394_dma_single_capture is wrong.
Expected result is call termination with DC1394_FAILURE.

Can some body comment this?

I use next solution:
Camera: Sony DFW-V500 or Imi tech Fire-i400
FireWire PCI card: Via Technologies, Host Controller rev 46
PIII 500MHz CPU PC

Thank you!
 
Yevgen


=====
x^a+y^a=z^a for integer [x,y,z,a]>2  [x,y,z,a]-?

Yahoo!?
Устали от спама? Yahoo! Почта предлагает наилучшую защиту от спама 
http://ru.mail.yahoo.com 



