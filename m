Message-ID: <43C6A3B5.6000004@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Problems with HDD detection over IEEE1394 in 2.6.15-git3
References: <Pine.LNX.4.60.0601121640150.1988@kepler.fjfi.cvut.cz>
In-Reply-To: <Pine.LNX.4.60.0601121640150.1988@kepler.fjfi.cvut.cz>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 12 10:47:00 2006
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Martin Drab <drab@kepler.fjfi.cvut.cz>
Cc: linux1394-devel@lists.sourceforge.net

Martin Drab wrote:
> Hi,
> 
> does anybody know what could this mean?
> 
> ------------------------------------
> [10250.028546] ieee1394: Error parsing configrom for node 0-00:1023
> [10250.028664] ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> [10257.011264] ieee1394: Node resumed: ID:BUS[0-00:1023]  GUID[0010100300002a25]
> [10257.017174] scsi2 : SBP-2 IEEE-1394
> [10257.996182] ieee1394: sbp2: Logged into SBP-2 device
> [10257.996228] ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> [10257.997361]   Vendor: Initio    Model: Maxtor 7Y250P0    Rev: 4.56
> [10257.997369]   Type:   Direct-Access                      ANSI SCSI revision: 00
> [10257.999410] SCSI device sda: 490234752 512-byte hdwr sectors (251000 MB)
> [10258.000529] sda: Write Protect is off
> [10258.000533] sda: Mode Sense: 86 0b 00 02
> [10284.640298] ieee1394: sbp2: aborting sbp2 command
> [10284.640303] sd 2:0:0:0:
> [10284.640305]         command: Mode Sense (10): 5a 00 08 00 00 00 00 00 54 00
> [10284.640317] ieee1394: sbp2: hpsb_node_write failed.
> [10284.640318]
> [10284.640322] ieee1394: sbp2: Bus reset in progress - rejecting command
> [10284.640327] ieee1394: sbp2: reset requested
> [10284.640329] ieee1394: sbp2: Generating sbp2 fetch agent reset
> [10284.640332] ieee1394: sbp2: hpsb_node_write failed.
> [10284.640334]
> [10284.640336] ieee1394: sbp2: Bus reset in progress - rejecting command
> [10284.640340] sd 2:0:0:0: scsi: Device offlined - not ready after error recovery
> [10284.640354] sda: got wrong page
> [10284.640356] sda: assuming drive cache: write through
> [10284.641205] sd 2:0:0:0: Attached scsi disk sda
> [10285.552299] ieee1394: Error parsing configrom for node 0-00:1023
> [10285.552446] ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[0010100300002a25]

"Bus reset in progress" and "hpsb_node_write failed" indicate 
transmission problems on the bus. I may be wrong but I can't see this 
being a software problem. Although...

> I'm getting this with kernel 2.6.15-git3

...when using such a kernel version, anything is possible. (I for one 
did not even test 2.6.15 yet.)

> whenever I insert an external HDD 
> in a ViPower IEEE1394 to IDE box. The IEEE1394 controller is
> 
> 00:0b.2 FireWire (IEEE 1394): Ricoh Co Ltd R5C552 IEEE 1394 Controller (rev 02)
> 00:0b.2 Class 0c00: 1180:0552 (rev 02) (prog-if 10)
>         Subsystem: 1025:0046
> 
> I didn't try this for quite a while, but if I remember correctly, it used 
> to work with older kernels (I'm not exactly sure with which ones at this 
> point, but I may try to find out, in case someone would be interested).
> 
> The same device works with the following controller and the same kernel 
> version (though the former one is a x86_64 and the latter one is just x86 
> system, but it's probably irrelevant):
> 
> 04:00.4 FireWire (IEEE 1394): ALi Corporation M5253 P1394 OHCI 1.1 Controller
> 04:00.4 Class 0c00: 10b9:5253 (prog-if 10)
>         Subsystem: 10b9:5253
> 
> There it looks like this:
> 
> -------------------------------------
> [4298607.659000] ieee1394: The root node is not cycle master capable; selecting a new root node and resetting...
> [4298608.587000] ieee1394: Error parsing configrom for node 0-00:1023
> [4298608.587000] ieee1394: Node changed: 0-00:1023 -> 0-01:1023
> [4298615.991000] ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0010100300002a25]
> [4298616.118000] scsi4 : SBP-2 IEEE-1394
> [4298617.222000] ieee1394: sbp2: Logged into SBP-2 device
> [4298617.222000] ieee1394: Node 0-00:1023: Max speed [S400] - Max payload [2048]
> [4298617.223000]   Vendor: Initio    Model: Maxtor 7Y250P0    Rev: 4.56
> [4298617.223000]   Type:   Direct-Access                      ANSI SCSI revision: 00
> [4298617.225000] SCSI device sdd: 490234752 512-byte hdwr sectors (251000 MB)
> [4298617.226000] sdd: Write Protect is off
> [4298617.226000] sdd: Mode Sense: 86 0b 00 02
> [4298617.228000] sdd: got wrong page
> [4298617.228000] sdd: assuming drive cache: write through
> [4298617.230000] SCSI device sdd: 490234752 512-byte hdwr sectors (251000 MB)
> [4298617.231000] sdd: Write Protect is off
> [4298617.231000] sdd: Mode Sense: 86 0b 00 02
> [4298617.233000] sdd: got wrong page
> [4298617.233000] sdd: assuming drive cache: write through
> [4298617.233000]  sdd: sdd1
> [4298617.255000] sd 4:0:0:0: Attached scsi disk sdd
> -------------------------------------

The Initio based bridges are a bit special since they announce HDDs as 
"Direct-Access" devices instead of "Direct-Access-RBC" like by far most 
other SBP-2 bridges do. On the other hand, the "got wrong page" message 
shows that the Initio bridge does not behave like Linux' SCSI high-level 
expects. But so far I know too litle about SCSI command sets to help fix 
such issues.

However this has nothing to do with the errors you get on the other 
controller.
-- 
Stefan Richter
-=====-=-==- ---= -==--
http://arcgraph.de/sr/



