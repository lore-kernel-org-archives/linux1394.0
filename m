Message-ID: <20021203121704.88089.qmail@web15104.mail.bjs.yahoo.com>
From: =?gb2312?q?fang=20peng?= <woodhead_woodhead@yahoo.com.cn>
Subject: HELP: Bad tcode while sending a AT packet
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  3 04:18:02 2002
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,all:
   I am now trying to send a Quadlet Read Request
packet to my OHCI device using OHCI module of
linux-1394 driver.But I can not get a Tx completed
interrupt,and just got a error code 
0x0B in bit0-4 of ATRQ register,which means A bad
tCode is associated with the packet.I check my AT
descriptor and packet quadlets ,the tcode is 0x4, It's
OK,
    What does this error means? Who can help me?
    

Best wishes.

            woodhead
            woodhead_woodhead@yahoo.com.cn

_________________________________________________________
Do You Yahoo!? 
"是IT精英吗？小试牛刀获时尚大奖！"
http://cn.promo.yahoo.com/cgi-bin/udb/u



