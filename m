Message-ID: <465E7407.8010009@joow.be>
Date: Thu, 31 May 2007 09:06:47 +0200
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Disabing cycle master on OHCI adapters
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I was browsing to the suspend-to-RAM patch, and saw the following line:

+	reg_write(ohci, OHCI1394_LinkControlSet,
+		  OHCI1394_LinkControl_rcvSelfID |
+		  OHCI1394_LinkControl_cycleTimerEnable |
+		  OHCI1394_LinkControl_cycleMaster);


This gives me the idea that it is possible to prevent the OHCI adapter 
from becoming cycle master. Last time I read  the spec I couldn't find a 
conclusive answer whether this is possible or not (as far as I can 
remember).

If it were possible, it would be nice to have some userspace control 
over this. In the case of FireWire audio devices you usually want the 
device to be the cycle master, as that eases sync a lot. The problem is 
that there is no definite way to force a certain node into 
cycle-masterness AFAIK. So being able to turn of the capability of the 
host could be a solution.

Any thoughts?

Pieter



