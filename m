Date: Thu, 3 Dec 2009 23:19:08 +0100 (CET)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: FireWire drivers changes in Linux 2.6.32
In-Reply-To: <tkrat.5e552b87076c5bf8@s5r6.in-berlin.de>
Message-ID: <tkrat.97b5cc4f5efbd2c7@s5r6.in-berlin.de>
References: <4B0196FD.9040402@s5r6.in-berlin.de>
	<4B181794.4050004@s5r6.in-berlin.de>
	<b170af450912031210p1e73c102q45c3896c632d0981@mail.gmail.com>
	<200912032211.24758.arnold@arnoldarts.de>
	<tkrat.5e552b87076c5bf8@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arnold Krille <arnold@arnoldarts.de>
Cc: linux1394-devel@lists.sourceforge.net, =?iso-8859-2?Q?Rafa=B3_Mi=B3ecki?= <zajec5@gmail.com>

> On  3 Dec, Arnold Krille wrote:
>> because the new stack is still missing for example support for accessing 
>> more then one device on the bus.
                 ^^^^^^
PS:  _Audio_ device, or more generally AV/C device.

To avoid possible misunderstandings:  The affected types of devices
(AV/C ones) include consumer video devices (camcorders, set top boxes),
also high-end camcorders and DV tapedecks, and audio devices.  But
professional video cameras (DCAM a.k.a IIDC compliant cameras) and
basically everything else is _not_ affected by this issue, also not
FireDTV devices which actually are AV/C devices but are controlled by a
kernel-driver rather than userspace clients.
-- 
Stefan Richter
-=====-==--= ==-- ---==
http://arcgraph.de/sr/




