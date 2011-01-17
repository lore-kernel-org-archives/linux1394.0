Date: Mon, 17 Jan 2011 08:54:33 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [Bug 26902] New: Firewire/V4L Losing Nodes
Message-ID: <20110117085433.172a26fb@stein>
In-Reply-To: <20110117084729.4c00ea72@stein>
References: <bug-26902-4803@https.bugzilla.kernel.org/>
	<20110117084729.4c00ea72@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: bugzilla-daemon@bugzilla.kernel.org
Cc: linux1394-devel@lists.sourceforge.net

What hardware do you use?  (FireWire controller according to lspci -nn, if
known make and model of the controller, whether it is PCI, PCIe, CardBus,
ExpressCard; and of course make and model of the attached FireWire device)

How do you supply power to the FireWire device?  (By its own PSU, or by
bus power; if the latter, does the FireWire controller have a direct
connection to the PC's PSU?)

Do you mean by watching video that you are getting the video from the
FireWire device, or is this simply video from a harddisk and the FireWire
device is not even used while the problems happen?
-- 
Stefan Richter
-=====-==-== ---= =---=
http://arcgraph.de/sr/



