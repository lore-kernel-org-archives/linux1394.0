From: Jody McIntyre <scjody@modernduck.com>
Subject: _Not_ getting rid of raw1394_update_config_rom?
Message-ID: <20050804202039.GP31896@conscoop.ottawa.on.ca>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  4 13:25:10 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have been working with config ROM stuff lately and I would prefer
_not_ to get rid of raw1394_update_config_rom.  Instead, we should
document its flaws in raw1394.h and strongly recommend that people use
raw1394_modify_config_rom instead.  This also means not deprecating
hpsb_update_config_rom in the kernel.

My reason is that there are things that can not be done by
raw1394_modify_config_rom, specifically changing non-user entries.  For
example, with the old API, I can change my Vendor ID and descriptor to
match an mLAN device in order to pretend to be that device.  This is not
possible using the new API as far as I can tell.

Comments?

Jody



