Message-ID: <41948BB3.4050407@mpifr-bonn.mpg.de>
From: eddy nussbaum <en@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Subject: IRM on Sony/Samsung Notebook not usable from remote
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 12 02:10:05 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

To run our astronomical infrared cameras using firewire. They send
their data streams via isoc channels to a bunch of notebooks. My
application based on libraw1394 needs to allocate isoc channels and
some bandwith from the IRM for this purpose.

I realized that if the IRM is placed on one of the Sony notebooks,
it is not possible to access the channel available registers via
the bus.

errno tells "Operation not permitted" in this case. In syslog of
another PC connected to the bus can be found:
    kernel: ieee1394: Current remote IRM is not 1394a-2000 compliant,
    resetting...
gscanbus tells, the node is IRM-capable. To access the IRM registers
from local is no problem. I tried Sony Vaio Notbooks PCG-FX902P,
PCG-FX905P, PCG-FR105 with kernel 2.6.8 (debian) and a Samsung
notebook P35XVM1500 with Win-XP.

Can anybody confirm this problem with notebook chipsets or can
anybody give me a tip what I'm doing wrong?


My workaround at the moment is to check if the IRM is placed on a
Sony node and to move isochrounous resource management by forcing
a good node to be root (Phy config packet sets the R Bit). But I
find this is not a very elegant way. It causes a bus reset that
would not be neccessary if IRM would work fine on the my Notebooks.

eddy


-- 
Edmund Nussbaum
Max-Planck-Institut fuer Radioastronomie
Auf dem Huegel 69
53121 Bonn
Germany
mailto:en@mpifr-bonn.mpg.de




