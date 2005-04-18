Message-ID: <42636F31.6030000@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
MIME-Version: 1.0
Subject: Re: 1394 hang on SiS chipset
References: <4257C68E.7010908@informatik.uni-bremen.de> <426237C9.7030900@s5r6.in-berlin.de>
In-Reply-To: <426237C9.7030900@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 18 02:39:13 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> But if it is a hardware bug of the Saintsong Latte and you must use the 
> Saintsong, would it help to power up the DFG/1394 a little later than 
> the Saintsong? There are power terminals available which switch their 
> ports on one after another, for example if too much startup current has 
> to be avoided or in order to power up a computer later than its 
> peripherals.

Thank you very much for your suggestion. Apparently the solution by the 
guys using the device is exactly that: They now manufacture a relay that 
plugs onto the parallel port of the computer that allows to switch off 
the power to the device :-P


> 
> Or would it help if you put a repeater or hub between PC and DFG/1394? 
> (You could first try with a FireWire disk or perhaps even another PC if 
> you don't have access to a repeater or hub.)

Unfortunately, the hub does not work :-( It was my first guess also.

Thanks,

  /Arne




