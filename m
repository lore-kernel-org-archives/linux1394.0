Message-ID: <20050221134723.3412.qmail@web17109.mail.tpe.yahoo.com>
From: alexjoyee <alexjoyee@yahoo.com.tw>
Subject: question about asynchronous transfer
In-Reply-To: <42199677.6080407@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb 21 05:48:00 2005
Content-Type: text/plain; charset=big5
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi All, 
   if a asynchronous device needs to tranfer a packet
which workload is 512byte and transfer speed is
100Mbit/s, so the bus bandwidth require 40.96us. If
the remaining bus bandwith of a 125us time frame is
25us. Is the hos controller will allow the device use
the 25us bandwith and transfer the remaining data on
the next frame OR the host will pass the transfer
authority to next device ??

Thanks 
alex

_______________________________________________________________________
Yahoo!奇摩電子信箱
免費容量250MB，信件在多也不怕
http://tw.promo.yahoo.com/mail_new/index.html



