Subject: Re: sbp2 device management(?) messed up in trunk
From: Jurgen Kramer <gtm.kramer@inter.nl.net>
In-Reply-To: <20040127000108.GI532@phunnypharm.org>
References: <200401262311.i0QNBWJP031287@einhorn.in-berlin.de>
	 <20040127000108.GI532@phunnypharm.org>
Message-Id: <1075236698.8658.24.camel@paragon.slim>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 27 13:18:58 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

On Tue, 2004-01-27 at 01:01, Ben Collins wrote:
> On Tue, Jan 27, 2004 at 12:14:03AM +0100, Stefan Richter wrote:
> > This is kernel 2.6.1 (a mandrake contrib kernel because I'm too
> > lazy to patch the one 3rd party filesystem I like to have by
> > myself) and the ieee1394 trunk 1108:
> 
> This has been fixed for some time. Try 2.6.2-rc2.

2.6.2-rc2 was just released yesterday ;-) But anyway I gave RC2 a try.
Unfortunately it doesn't work for me :-( :

sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
scsi1 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out

My CDRW drive still fails to be properly discovered. After adding
another device to the bus:

ieee1394: Node 0-00:1023 has non-standard ROM format (0 quads), cannot
parse
ieee1394: Node changed: 0-00:1023 -> 0-01:1023
ieee1394: Node changed: 0-01:1023 -> 0-02:1023
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: Node added: ID:BUS[0-00:1023]  GUID[0030e001700104bf]
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: IomintSA  Model: MCE3130AP-MO1300  Rev: 0011
  Type:   Optical Device                     ANSI SCSI revision: 02
Attached scsi removable disk sda at scsi1, channel 0, id 0, lun 0
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out

What can this be? I am still digging myself, it seems that nodemgr
somehow threats its ROM differently then it did when the device still
worked with 2.4. Is there a program which can decode the config ROM if i
feed it all the necessary data? That would really speedup things.


Jurgen

Nb for a quick hack. If I remove lines 608 en 609 from sbp2.c the CDRW
works as normal (with some difficulty as I reported before).

sbp2: $Rev: 1096 $ Ben Collins <bcollins@debian.org>
scsi3 : SCSI emulation for IEEE-1394 SBP-2 Devices
ieee1394: sbp2: Error logging into SBP-2 device - login timed-out
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-01:1023: Max speed [S400] - Max payload [2048]
  Vendor: PLEXTOR   Model: CD-R   PX-W2410A  Rev: 1.04
  Type:   CD-ROM                             ANSI SCSI revision: 02
ieee1394: sbp2: Logged into SBP-2 device
ieee1394: sbp2: Node 0-00:1023: Max speed [S400] - Max payload [2048]
  Vendor: IomintSA  Model: MCE3130AP-MO1300  Rev: 0011
  Type:   Optical Device                     ANSI SCSI revision: 02
Attached scsi removable disk sda at scsi3, channel 0, id 1, lun 0







