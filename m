From: Olaf Hering <olh@suse.de>
Subject: getting info about connected devices
Message-ID: <20030610093453.GA15987@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun 10 02:35:14 2003
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

the USB system provides nodes like /proc/bus/usb/x/y
ieee1394 has no such tree to tell the userland about connected devices.
How is the userland supposed to get a list of available devices?
Is the /proc/bus/ieee1394/devices format stable, or can it change any time?
Can one rely on the current content format?
I see no docu about it in the Documentation/ directory.


Gruss Olaf

-- 
USB is for mice, FireWire is for men!



