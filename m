From: Olaf Hering <olh@suse.de>
Subject: missing delay during driver initialization
Message-ID: <20030423162520.GB18353@suse.de>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 09:26:08 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

is there a good technical reason why root filesystem on Firewire is not
supported? the ohci1394 returns control much too early, that means sbp2
can jump in while the init (or whatever happens there in the background)
is still in progress. Login fails and there is no drive.

This happens with drivers compiled into the kernel and with having
everything as module. Why does ohci return too early?


Gruss Olaf

-- 
USB is for mice, FireWire is for men!



