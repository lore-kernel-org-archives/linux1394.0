From: Kohei Ogura <koh39@sfc.wide.ad.jp>
Message-ID: <20030802061904489789.GyazMail.koh39@sfc.wide.ad.jp>
Subject: How to dump AV/C commands??
Mime-Version: 1.0 (GMessage framework 0.9.9.9.3)
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Aug  1 15:05:48 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
I'm new to this mailing list.

I have a probrem dumping AV/C commands with linux, sended from Windows 
application.

I'm using an Analog DV-converter which can recieve analog TV stream and 
convert it to DV stream. This device has an Windows application which 
can control the channel of the tuner and other stuffs. I'm trying to 
dump the command send by Windows with Linux by making fcp_handler and 
wait the command with loop_iterate. But the iterate doesn't even 
response.

Linux(reciever) ---- DV Converter ---- Windows(sender)

The version of the library are like this.
libraw1394 0.9.0
libavc1394 0.4.1

The product name of the DV converter is GV-1394TV
http://www.iodata.jp/news/200301/gv-1394tv.htm

Any one have an idea?

Regards,
Kohei



