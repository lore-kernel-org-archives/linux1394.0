Subject: Re: 2.4.21-pre6 with Rev 893 hangs on load of ohci1394
References: <qwwfzoe13nf.fsf@decibel.fi.muni.cz>
	<20030419231348.GB2528@phunnypharm.org>
	<qwwbrz212eb.fsf@decibel.fi.muni.cz>
	<20030420000755.GD2528@phunnypharm.org>
From: Petr Konecny <pekon@informatics.muni.cz>
In-Reply-To: <20030420000755.GD2528@phunnypharm.org>
Message-ID: <qww65pa102z.fsf@decibel.fi.muni.cz>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Apr 19 17:32:09 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

>>>>> Ben Collins (Ben) said:

 Ben> Does it happen without any devices attached, and if not what occurs
 Ben> after loading ohci1394 and then attaching a device? Is hotplug enabled?
 Ben> If so, disable it to make sure the lockup is in ieee1394/ohci1394 and
 Ben> not in some module loaded by hotplug for an attached device.
Hangs without any devices and with /bin/true in /proc/sys/kernel/hotplug.

                                                Petr



