From: Georg Sauthoff <g.sauthoff@gmx.net>
Subject: Error parsing configrom (hd)
MIME-Version: 1.0
Message-Id: <200407281313.04508.g.sauthoff@gmx.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 28 04:14:13 2004
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I try to use an 160Gb hard drive inside an 3.5" external Firewire/USB2.0 Combo 
box with no success under kernel 2.6.8-rc2).
At http://www.uni-bielefeld.de/~gsauthoff/ieee1394.log you can find the 
kern.log from two ieee1394 sessions. The first session is without extensive 
logging enabled. In the second session I used modules compiled with extensive 
logging enabled.

Shortly i get 'Error parsing configrom' and 'Current remote IRM is not 
1394a-2000 compliant' from this device. Of course the sbp2 module is not 
loaded automatically then.

The HD-case is an 'IcyBox IB-350UE'; it is marked as 'Does not work for me' in 
the compatibility database: http://www.linux1394.org/view_device.php?id=748
But slightly different log in the description.

The case works at an USB2.0 port fine. At the Firewire controller (PCI card 
with VIA chip) works an other 2.5" Firewire/USB2.0 case with a work around 
(use serialized_io=1).

Is there something I can try to make this case work with ieee1394/linux? Or do 
you need some specific information/tests?

Regards
Georg Sauthoff



