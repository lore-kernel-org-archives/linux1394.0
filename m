From: Wolfgang Pfeiffer <roto@gmx.net>
Subject: Re: Addendum III (Promised: the last one :) Re: [PPC] 2.6.14.1: Loading FireWire disk fails. [ ... ]"
Message-ID: <20051130195020.GB2891@localhost>
References: <20051113181401.GA3038@localhost> <20051126204300.GB2901@localhost> <20051126221454.GD2901@localhost> <4389C6EE.1070800@s5r6.in-berlin.de> <20051127171731.GA2899@localhost> <438A4476.9010601@s5r6.in-berlin.de> <20051129232728.GA3267@localhost> <438D6611.4030000@s5r6.in-berlin.de> <20051130191603.GA2891@localhost>
MIME-Version: 1.0
In-Reply-To: <20051130191603.GA2891@localhost>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 30 11:51:09 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Wed, Nov 30, 2005 at 08:16:03PM +0100, Wolfgang Pfeiffer wrote:

> 
> 'K: gscanbus says on 
> 
> S400 1394:


   [ ... ]

I realised *after* sending my last message that gscanbus started with
errors for the results that I pasted to my last email: errors like this:

--------------------------------------
$ sudo gscanbus 
/home/shorty/.gtkrc.mine:2: error: unexpected identifier `xthickness', expected character `}'
Error while reading from IEEE1394: : Resource temporarily unavailable
Error while reading from IEEE1394: : Invalid argument
-------------------------------------


So I just repeated the whole test, this time without the IEEE1394
errors above (but still with the ".gtkrc.mine:2: error") and it
seems there are only minor differences for the 
S400 Unknown 
output, where this time I get different results for Port0, Port1, Port2:


--------------------------------------------------
SelfID Info
-----------
Physical ID: 1
Link active: No
Gap Count: 63
PHY Speed: S400
PHY Delay: <=144ns
IRM Capable: No
Power Class: -1W
Port 0: Connected to parent node
Port 1: Not connected
Port 2: Connected to child node
Init. reset: No

CSR ROM Info
------------
GUID: 0x0000000000000000
Node Capabilities: 0x00000000
Vendor ID: 0x00000000
Unit Spec ID: 0x00000000
Unit SW Version: 0x00000000
Model ID: 0x00000000
Nr. Textual Leafes: 0

Vendor: (null)
Textual Leafes: 

AV/C Subunits
-------------
N/A

--------------------------------------------------

Not being sure on those different port results: Perhaps I simply
plugged the Firewire cable to a different connector at the SCSI board
(I have 2 of those connectors at this board). But in the end I don't
know whether the "unknown" output above is related to the SCSI disk
here at all ...

Best Regards

Wolfgang
  

-- 
Wolfgang Pfeiffer
http://profiles.yahoo.com/wolfgangpfeiffer

Key ID: E3037113
Key fingerprint = A8CA 9D8C 54C4 4CC1 0B26  AA3C 9108 FB42 E303 7113



