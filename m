Message-ID: <42080B1C.2080701@osdl.org>
From: "Randy.Dunlap" <rddunlap@osdl.org>
MIME-Version: 1.0
Subject: sbp2: sync message after unplug
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Feb  7 16:44:28 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I saw this today after unmounting and disconnecting a firewire drive
on 2.6.11-rc3:

ieee1394: Node changed: 0-01:1023 -> 0-00:1023
ieee1394: Node suspended: ID:BUS[0-00:1023]  GUID[00063a27d4000013]
Synchronizing SCSI cache for disk sda:


I'll look into it later, but I wanted to log it here too.

-- 
~Randy



