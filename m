Message-ID: <20021205061515.8555.qmail@web15105.mail.bjs.yahoo.com>
From: =?gb2312?q?fang=20peng?= <woodhead_woodhead@yahoo.com.cn>
Subject: OHCI DMA context program memory format?
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  4 22:16:01 2002
Content-Type: text/plain; charset=gb2312
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all:
   I am testing my OHCI host controller tsb12lv26.
Now I am puzzled with the DMA context program and 
its packet data format which resides in host memory.
According OHCI standard, the dma context use dma
descriptor which followed with non-standard 1394
packet header and dada buffer.But 1394 packet is
intrinsic based big-endian,while pci bus
little-endian. So OHCI use a noByteDataSwap bit to
control whether to swap the packet data.Here comes my
question,
that is:
    THe two descriptor OUTPUT_LAST_IMMEDIATE and
OUTPUT_MOREIMMEDIATE includes 8 quadlets which reside
in little-endian host memory, first 4 quadlets is for
some information element, and the second 4 quadlet is
a non-standard 1394 packet. 
     What endian the descriptor context use? the first
4 quadlets is little-endian? What about the second 4
quadlets? and what about the data buffer the
descriptor links? Because OHCI device will swap data
but ignore 1394 packet header, will it lead to
the different endian formats in host memory?
    I am appreciated if u r willing give me some information.

_________________________________________________________
Do You Yahoo!? 
"是IT精英吗？小试牛刀获时尚大奖！"
http://cn.promo.yahoo.com/cgi-bin/udb/u



