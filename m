Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <10A90EF0-10C7-11D9-B089-003065DBFE3C@monsterbot.com>
Content-Type: multipart/mixed; boundary=Apple-Mail-129--100485765
From: john Galloway <jrg@monsterbot.com>
Subject: update, iSight and EPIA VIA MII-10000
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Sep 27 14:42:07 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--Apple-Mail-129--100485765
Content-Type: text/plain;
	charset=US-ASCII;
	format=flowed
Content-Transfer-Encoding: 7bit

background: iSight doesn't work (config rom can not
	be read, seemingly due to timeouts) with the on-board
	VIA VT6307S chip on a VIA EPIA MII-10000 mini-itx board
	using a 2.6.8.1 kernel, despite this interface working
	for a maxtor FW drive.

update: I finally managed to get a PCI extender (a flex
	riser turned out to be the most useful) so that I can
	plug a PCI card into the mini-itx board's PCI slot. I
	used a no name 1394 card that uses the VIA VT6306	chip.  It fails in 
exactly the same way as the onboard
	VT6307S chip.  However if I plug this same card into my
	Dell PC running the same 2.6.8.1 kernel it works with
	my iSight just fine.  Actually in this test the kernel
	on the Dell was built for a P4 and the mini-itx for
	a VIA/C3, but in the past I have run the C3 binary
	on the Dell and run a generic P3 binary on both with
	no differences with respect to 1394.

	This is excellent news!  As it means that the problem is
not likely to be the on board VIA chip's interaction with the
iSight, but something in how the core 1394 modules work on the
mini-itx board with the VIA eden processor and that is much more
likely to be fixable than some sort of chip workaround.

    I haven't a clue yet on just what the problem might be and
hadn't really planned on doing an kernel debugging for this
project but this is definitely good news.

    As always suggestions most welcome.
  	-jrg



--Apple-Mail-129--100485765
Content-Transfer-Encoding: quoted-printable
Content-Type: text/directory;
	x-unix-mode=0644;
	name="John Galloway.vcf"
Content-Disposition: attachment;
	filename="John Galloway.vcf"

BEGIN:VCARD
VERSION:3.0
N:Galloway;John;;;
FN:John=20Galloway
ORG:Monsterbot;
EMAIL;type=3DINTERNET;type=3DHOME;type=3Dpref:jrg@dbengines.com
EMAIL;type=3DINTERNET;type=3DHOME:jrg@monsterbot.com
TEL;type=3DHOME;type=3Dpref:(408)=20259-5058
item1.ADR;type=3DHOME;type=3Dpref:;;795=20Beaver=20Creek=20Way;San=20=
Jose;CA;95133-1236;US
item1.X-ABADR:us
URL:http://www/dbemgomes.com/jrg
END:VCARD

--Apple-Mail-129--100485765--




