Subject: PATCH: add support for sending PHY config packets
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1050699005.589.2638.camel@stevek>
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary="=-LnyUbM7Kbh2bTDkprjic"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Apr 18 13:51:02 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

--=-LnyUbM7Kbh2bTDkprjic
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

All,
Attached is a patch that adds the ability to send PHY configuration
packets.  There are also a few clean ups in it as well.

Details:

trunk/ieee1394_core.[ch]
- Added hpsb_send_phy_config().
- Removed hpsb_check_cycle_master().  While verifying that the root node
is cycle master capable should be done, this function was not checking
that the root was cycle master capable.  It was checking if the local
node was the IRM and not the root, which is a valid configuration so
long as the root node is cycle master capable.  A more correct check has
been added to nodemgr_do_irm_duties() in its place.

trunk/nodemgr.c
- Modified nodemgr_do_irm_duties().  If there is no bus manger, the
local node is the IRM, the node count is greater than 1, and the root
node is cycle master capable, then set the current root node's PHY's
force_root bit.  If the current root node is not cycle master capable,
then reset and make ourselves the root node.
- Changed name of nodemgr_check_root_capability() to
nodemgr_check_irm_capability() to better reflect what that function is
checking.  Also, call hpsb_send_phy_config() before issuing the bus
reset.

branches/linux-2.4/ieee1394_core.[ch]
- Added hpsb_send_phy_config().

branches/linux-2.4/nodemgr.c
- Changed name of nodemgr_check_root_capability() to
nodemgr_check_irm_capability() to better reflect what that function is
checking.  Also, call hpsb_send_phy_config() before issuing the bus
reset.
- Note, that I did not do the same cycle master check in
nodemgr_do_irm_duties() because the linux-2.4 branch version of nodemgr
does not have the ability to lookup node entries on a per host basis
like the trunk version does.



-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com

--=-LnyUbM7Kbh2bTDkprjic
Content-Disposition: attachment; filename=phy_config.patch.gz
Content-Type: application/x-gzip; name=phy_config.patch.gz
Content-Transfer-Encoding: base64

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
AA==

--=-LnyUbM7Kbh2bTDkprjic--




