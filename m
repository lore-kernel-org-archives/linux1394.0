Message-ID: <43C58FC9.7080601@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: mdelay in ohci1394's interrupt handler (was Re: Init failure)
References: <43A4A8D1.2060906@eagercon.com> <43C572AF.8000206@s5r6.in-berlin.de> <43C5785B.1080709@eagercon.com>
In-Reply-To: <43C5785B.1080709@eagercon.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 11 15:09:02 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Michael Eager <eager@eagercon.com>
Cc: linux1394-devel@lists.sourceforge.net

Michael Eager wrote:
> OK, so the "Badness" doesn't appear to be related to the problem
> connecting to the device.
> 
> There seems to be a problem in initialization:
> gscanbus gives:
>    GUID: 0x2323232323232323
>    Node Capabilities: 0x000083C0
>    Vendor ID: 0x00232323
>    Unit Spec ID: 0x0000005E
>    Unit SW Version: 0x00000001
>    Model ID: 0x00000000
>    Nr. Textual Leafes: 1
> 
> GUID and Vendor ID seem garbled.
> 

The warning and stack dump are of course unrelated to the problems (1. 
bogus GUID and vendor ID, 2. inability to access a Nicon ED 4000 
scanner). The delay in ohci_hw_csr_reg is probably also unrelated. If 
you want to verify this, you can comment the entire for(){} loop out of 
ohci_hw_csr_reg. The reading of OHCI1394_CSRControl is not necessary to 
complete the operation, it is only necessary to wait for the moment 
*when* the operation was completed. But the code path which triggers the 
Badness (host_rest) does not really need to wait for it. Other code 
paths probably do though.

Do kernel messages appear in the syslog when you connect the scanner? If 
not, do messages appear if you compile the 1394 drivers with "excessive 
debugging output" enabled?
-- 
Stefan Richter
-=====-=-==- ---= -==--
http://arcgraph.de/sr/



