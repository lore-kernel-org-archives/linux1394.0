From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: Re: Initialization Differences between Windows and Linux OHCI
Message-ID: <20040623075002.GA23778@localhost>
References: <C00B6C1383C86F4FAF2A4AF408B241A72E6E40@hi-mail01.de.bosch.com>
Mime-Version: 1.0
In-Reply-To: <C00B6C1383C86F4FAF2A4AF408B241A72E6E40@hi-mail01.de.bosch.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun 23 00:51:02 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Reinhardt Danilo (FV/SLM)" <Danilo.Reinhardt@de.bosch.com>
Cc: "Linux1394 (E-Mail)" <linux1394-devel@lists.sourceforge.net>

Reply to the mail from Reinhardt Danilo (FV/SLM) (Danilo.Reinhardt@de.bosch.com):

> Thanks Arne. 
> 
> I dont know if its a WDM driver or if its build on top of m$ originals driver, but i've run a wdm sniffer on the driver and got some output. I've no idea how to interepret this output. I will try to read the ddk. 
> 
> Do you know the packet format for ohci wdm packets?

Reinhardt, 

You should at first check whether the nital driver replaces the MicroSoft OHCI bus driver. To do this, go to the device manager and check whether the "Texas Instruments OHCI Compliant IEEE1394 Host Controller" is still available in the "IEEE 1394 Bus Host Controllers" section ( strings may change for localized versions of Windows ). For a first check it may also be enough to simply connect a IEEE1394 harddisk or a firewire camera. If this device is seen by Windows, then chances are that nital did not replace the original driver - otherwise nital has replaced the ohci1394.sys driver and you are out of luck with your WDM sniffer. 

I would bet nital has replaced the original driver. So I see only the chance to either ask TI directly ( you have done that, haven't you? ;-) ) or to try to reverse engineer the nital driver. I would first go to TI and try hard to get a technican on the phone - my experiences with TI aren't all that bad. 

If this does not work out, I would try the wrapper as a last resort - if you are lucky and your project budget can effort such a development and if you have some expert for WDM drivers around ;-)

 -Arne


> 



