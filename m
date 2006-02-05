From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: bus manager contention (was Re: firewire disk write speeds)
Message-ID: <20060206035619.GL22002@conscoop.ottawa.on.ca>
References: <43DACB11.1070808@snet.net> <43DB3657.3000504@s5r6.in-berlin.de> <fd8d0180601300418u9b3c30ei@mail.gmail.com> <43DE65D8.6020605@s5r6.in-berlin.de> <20060131052012.GA9667@conscoop.ottawa.on.ca> <43DF180E.3050400@s5r6.in-berlin.de> <20060204031214.GB22002@conscoop.ottawa.on.ca> <43E4A0AC.5000701@s5r6.in-berlin.de> <20060205212452.GI22002@conscoop.ottawa.on.ca> <43E683F1.4010108@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43E683F1.4010108@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  5 19:58:03 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, Feb 06, 2006 at 12:02:09AM +0100, Stefan Richter wrote:

> Yes, at the ROM, particularly the bus info block which is indeed at 
> offset 0x408. I actually looked at the sysfs attribute created by 
> nodemgr from the bus options. But gscanbus reads of course the same.

Strange.

scjody@gribbl:/sys/bus/ieee1394/devices/0050e4fffe905964$ cat vendor_name_kv 
Apple Computer, Inc.
scjody@gribbl:/sys/bus/ieee1394/devices/0050e4fffe905964$ cat bus_options 
IRMC(1) CMC(1) ISC(1) BMC(0) PMC(0) GEN(4) LSPD(0) MAX_REC(2048) MAX_ROM(0) CYC_CLK_ACC(0)

OSX 10.4.something, pcilynx.  I'll stick an ohci card in there at some
point.

Cheers,
Jody

> -- 
> Stefan Richter
> -=====-=-==- --=- --=-=
> http://arcgraph.de/sr/
> 
> 
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD SPLUNK!
> http://sel.as-us.falkag.net/sel?cmd=lnk&kid=103432&bid=230486&dat=121642
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

-- 



