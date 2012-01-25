Date: Wed, 25 Jan 2012 21:26:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Firewire_ohci error
Message-ID: <20120125212641.6149bb9d@stein>
In-Reply-To: <D441417E0DA9A04492DABBEA6934666801290D@CUTMBX2.cut.ac.za>
References: <D441417E0DA9A04492DABBEA6934666801290D@CUTMBX2.cut.ac.za>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sf.net>
To: Pillay Lance <lpillay@cut.ac.za>
Cc: linux1394-devel@lists.sf.net

On Jan 25 Pillay Lance wrote:
> I get a firewire_ohci: Register access failure on my Dell M4600

According to what I find on the web, the M4600 contains a

	FireWire (IEEE 1394): O2 Micro, Inc. Device 11f7 (rev 05)
	SD Host controller: O2 Micro, Inc. Device 8320 (rev 05)
	Mass storage controller: O2 Micro, Inc. Device 8330 (rev 05)

combi controller.  This chips is known to emit the interrupt which causes
the message that you got in the kernel log.  Here is a summary of possible
problems after this kind of failure:
http://marc.info/?l=linux1394-devel&m=132533395400436
-- 
Stefan Richter
-=====-===-- ---= ==--=
http://arcgraph.de/sr/

