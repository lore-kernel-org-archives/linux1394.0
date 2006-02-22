From: Andreas Plesch <plesch@fas.harvard.edu>
MIME-Version: 1.0
Message-ID: <17404.34365.541175.459089@fels.sger.harvard.edu>
Subject: Re: [PATCH] sbp2: update 36byte inquiry workaround (fix compatibility
 regression)
In-Reply-To: <43FC0A11.3000909@s5r6.in-berlin.de>
References: <tkrat.5fb1b168e0d808fe@s5r6.in-berlin.de>
	<43EE574D.50301@s5r6.in-berlin.de>
	<17392.60453.542960.329839@fels.sger.harvard.edu>
	<43F0FBA9.90500@s5r6.in-berlin.de>
	<17393.5791.721345.486171@fels.sger.harvard.edu>
	<43F23D4C.2060303@s5r6.in-berlin.de>
	<17394.33874.983458.914288@fels.sger.harvard.edu>
	<43FC0A11.3000909@s5r6.in-berlin.de>
Reply-To: andreas_plesch@harvard.edu
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 22 07:48:02 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

>>>>> "Stefan" == Stefan Richter <stefanr@s5r6.in-berlin.de> writes:

    Stefan> Andreas Plesch wrote: ...
    >> neither linux 2.6 nor win xp or win2k recognized the drive in
    >> any way, so I have to assume the hardware is defective.

    Stefan> do you have the enclosure still around and could take a
    Stefan> look what bridge chip it contains? I am interested to know
    Stefan> whether it is the same one as in a few other devices which
    Stefan> reportedly trigger the QPS's blacklist entry in sbp2.  --

Luckily I still have the enclosure. There are three black, square
chips. From left to right as well as from largest to smallest these
are:

1) square, 4 x 11 pins, possibly replacable

SST
89C58
33-C-NJ
0117011-CA

2) square, 4 x ca. 30 pins, bridge chip

initio
INIC-1420L
D11P
MCK4G-000
200203

3) square, 4 x ca. 18 pins, burned

NEC JAPAN
07285208 ?
0209KP003 ?

A quick google search brings up

http://www.initio.com/products/14xx.htm#400

which links to

http://www.initio.com/pdfs/1420ds_2.pdf

but I could not find better specs. The 1430 has a more extensive spec pdf.

So the initio 1420 is the bridge chip. Well, due to the clear burning
now I know the drive definitely was defective. The drive mechanism
works well as an internal drive.

Initio has a firmware update for the 1430

http://www.initio.com/support/1430/1430support.htm

which indicates that there could have been problems with the 1420 the as well.

I will keep the enclosure around a little bit longer although now I
know for sure the bridge is broken.

Hope this helps,

Andreas



