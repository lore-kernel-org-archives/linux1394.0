From: Gene Heskett <gene.heskett@gmail.com>
Subject: Re: firewire question, kernel-2.6.38.4
Date: Fri, 29 Apr 2011 18:01:57 -0400
References: <201104281025.37767.gene.heskett@gmail.com>
	<4DBAB03C.5050002@ladisch.de> <20110429201852.66ffa555@stein>
In-Reply-To: <20110429201852.66ffa555@stein>
MIME-Version: 1.0
Message-Id: <201104291801.57404.gene.heskett@gmail.com>
Content-Type: Text/Plain;
  charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Friday, April 29, 2011 05:48:47 PM Stefan Richter did opine:

> On Apr 29 Clemens Ladisch wrote:
> > Gene Heskett wrote:
> > > Apr 29 06:46:45 coyote klogd: firewire_core: skipped bus
> > > generations, destroying all nodes Apr 29 06:46:46 coyote klogd:
> > > firewire_core: rediscovered device fw0 Apr 29 06:46:46 coyote
> > > klogd: firewire_ohci: AT spd 0 tl 23, ffc1 -> ffc0, ack_pending ,
> > > QR req, fffff0000400 Apr 29 06:46:46 coyote klogd: firewire_ohci:
> > > AR spd 0 tl 23, ffc0 -> ffc1, ack_complete, QR resp = 04048001
> > > (snipped)
> > > Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 05, ffc1 ->
> > > ffc0, ack_pending , QR req, fffff0000450 Apr 29 06:46:46 coyote
> > > klogd: firewire_ohci: AR spd 0 tl 05, ffc0 -> ffc1, ack_complete,
> > > QR resp = 536f6e79 Apr 29 06:46:46 coyote klogd: firewire_core:
> > > created device fw1: GUID 08004601044684e4, S100
> > 
> > Now the configuration ROM has been read, and the device has been
> > initialized correctly and completely.
> 
> Yep, and the config ROM is entirely valid; annotated listing is included
> below.
> 
> (Like with many other camcorders, it is a 1394-1995 rather than
> 1394a-2000 style Config ROM with "irmc 1, cmc 1, isc 1, bmc 0" flags. 
> There may be an outdated if not buggy IRM implementation in this
> device.)
> 
> > > Apr 29 06:46:46 coyote klogd: firewire_ohci: AT spd 0 tl 06, ffc1 ->
> > > ffc0, ack_complete, BW req, fffff0000b00 8,0 Apr 29 06:46:46 coyote
> > > klogd: firewire_ohci: AR spd 0 tl 06, ffc0 -> ffc1, ack_pending ,
> > > BW req, fffff0000d00 8,0 Apr 29 06:46:46 coyote klogd:
> > > firewire_ohci: AT spd 0 tl 06, ffc1 -> ffc0, ack_complete, W resp
> > 
> > Apparently, many distributions have some udev rule that runs a program
> > that pokes at AV/C devices.
> 
> I think this is a hald helper.
> 
> > My crystal ball tells me this is a SUBUNIT
> > INFO command with a response of NOT IMPLEMENTED.
> > 
> > Anyway, this doesn't hurt.
> 
> Let's say it should not hurt. :-)
> 
> > > Apr 29 06:46:48 coyote klogd: firewire_core: giving up on config rom
> > > for node id ffc0
> > 
> > Now this is strange: device initialization was completed, the kernel
> > has not actually tried to access the device, but now we are in the
> > init code again, and it thinks it cannot access the device. 
> > Farewell, /dev/fw1, we barely knew you.  :-(
> > 
> > Stefan, I don't quite understand this asynchronous device lifetime
> > stuff, but might it be possible that some work from the previous
> > duplicated or aborted bus reset was still queued, gets executed
> > afterwards (or in parallel?), and fails its read transactions due to
> > a now wrong generation value?
> 
> This should not happen.  But this log message with its timestamp and
> context lets me suspect that we have a bug in this regard.  When the
> workqueue infrastructure was changed, I did review whether
> core-device.c's assumptions would break.  Maybe missed something.  We
> may have to get back to that after Gene's libraw1394 v1 vs. v2
> installation problem is sorted out.

That is not likely to be soon sorted, there are at least 50 other pkgs 
built against the older code, including much of kde-4.6.2 and apparently 
all of vlc!

Translation:  I am stuck with kino.

> --------
> So, here is the Configuration ROM from 06:46:46:
> 
>                ROM header and bus information block
>               
> ----------------------------------------------------------------- 400 
> 04048001  bus_info_length 4, crc_length 4, crc 32769
> 404  31333934  bus_name "1394"
> 408  e0644000  irmc 1, cmc 1, isc 1, bmc 0, cyc_clk_acc 100, max_rec 4
> (32) 40c  08004601  company_id 080046     | Sony Corporation
> 410  044684e4  device_id 01044684e4  | EUI-64 08004601044684e4
> 
>                root directory
>               
> ----------------------------------------------------------------- 414 
> 0006e69e  directory_length 6, crc 59038
> 418  03080046  vendor: Sony Corporation
> 41c  8100000a  --> descriptor leaf at 444
> 420  173800ec  model
> 424  8100000c  --> descriptor leaf at 454
> 428  0c0083c0  node capabilities per IEEE 1394
> 42c  d1000001  --> unit directory at 430
> 
>                unit directory at 430
>               
> ----------------------------------------------------------------- 430 
> 0004c8f3  directory_length 4, crc 51443
> 434  1200a02d  specifier id: 1394 TA
> 438  13010001  version: AV/C
> 43c  173800b8  model
> 440  8100000b  --> descriptor leaf at 46c
> 
>                descriptor leaf at 444
>               
> ----------------------------------------------------------------- 444 
> 00039e26  leaf_length 3, crc 40486
> 448  00000000  textual descriptor
> 44c  00000000  minimal ASCII
> 450  536f6e79  "Sony"
> 
>                descriptor leaf at 454
>               
> ----------------------------------------------------------------- 454 
> 0005d547  leaf_length 5, crc 54599
> 458  00000000  textual descriptor
> 45c  00000000  minimal ASCII
> 460  4443522d  "DCR-"
> 464  54525634  "TRV4"
> 468  36300000  "60"
> 
>                descriptor leaf at 46c
>               
> ----------------------------------------------------------------- 46c 
> 000563c0  leaf_length 5, crc 25536
> 470  00000000  textual descriptor
> 474  00000000  minimal ASCII
> 478  44562d56  "DV-V"
> 47c  43520000  "CR"
> 480  00000000

No more than I know, that looks ok.  This camera is getting 'long in the 
tooth' in electronic dog years, but it has been trouble free, burning up 
about 40 digital Hi-8 metal tapes so far, with fewer dropouts per hour than 
an early dvc-pro broadcast deck ever did, pretty good when a $450 (new) 
camera's tape deck works cleaner that a $3k to $30k, depending on features, 
piece of broadcasting equipment.  Those FWIW, used a head assembly about 
the same size as this camera does, but currently costing about $5.7k as a 
replacement part from Panasonic.  As a retired broadcast engineer, I have 
installed about 20 of those heads in my former life so I am familiar with 
the procedure. ;-)

-- 
Cheers, Gene
"There are four boxes to be used in defense of liberty:
 soap, ballot, jury, and ammo. Please use in that order."
-Ed Howdershelt (Author)
<http://tinyurl.com/ddg5bz>
<http://www.cantrip.org/gatto.html>
The only "ism" Hollywood believes in is plagiarism.
		-- Dorothy Parker



