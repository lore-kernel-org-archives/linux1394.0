From: "James Goodwin" <jamesg@filanet.com>
Subject: RE: sbp2
Message-ID: <OLEAJILPACPICKCLJJHCOENKDFAA.jamesg@filanet.com>
MIME-Version: 1.0
In-Reply-To: <20021202103541.GA2055@superduper.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Dec  3 15:16:05 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Sam Clegg <sam@superduper.net>
Cc: "Linux1394-Devel@Lists. Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

Hi Sam,

I've copied the 1394 dev reflector, as this may be of interest to others.
=)

> Thanks for your great work on getting firewire drives working
> with linux.  I've been using mine for about 6 months now with
> great performance.  My drive in a standard IBM travelstart 40Gb
> inside an enclosure made by century called a zipang.  It shows
> up as:
> ieee1394: Device added: Node[01:1023]  GUID[00e0370000006553] [CENTURY
corporation ]
> I am running 2.4.20-acpi. I am getting the occasional error from sbp2
> when I start to copy files onto the drive (never when I read from it).
> It seems to only happen about 2 or 3 times at the beginning of large
> writes to the disk:
> ieee1394: sbp2: sbp2util_allocate_request_packet - no packets available!
> ieee1394: sbp2: sbp2util_allocate_write_request_packet failed
> ieee1394: sbp2: aborting sbp2 command
> Read (10) 00 00 00 ef 63 00 00 01 00
> Each time this happened the I/O on the disk hangs for about 20 second.
> Hove you seen this before?  Can I help to fix or debug it?  BTW, I am
> running on a Sony laptop with builtin firewire and it requires the
> ACPI patch from acpi.sf.net.  I don't remember ever having this
> problem with 2.4.18.

There have been some changes related to packet pool creation recently. It
may be that the task queue which returns request packets to the free pool is
starved for a while during this heavy I/O...

Here are a couple suggestions:
- Try the serialized I/O module load option (e.g. insmod sbp2.o
sbp2_serialize_io=1). This will cost you a little bit in performance, as all
I/O to the driver is serialized.
- Try updating to the latest from subversion (http://www.linux1394.org/)

> Also, you say that fat32 is a performance problem on sbp2 drives.  Can
> this be overcome or is it fundamental to the design of fat32?
> thanks
> sam

This was certainly an issue on 2.2 and earlier kernel versions (design
issues). I've not done any fat32 testing under 2.4 and later, but it may
very well be much improved these days.   =)

Cheers,
--James





