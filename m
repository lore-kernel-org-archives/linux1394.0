Subject: Possible bug in linux-2.4 branch ohci1394.c
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1049307680.1899.1578.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  2 10:25:10 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I was looking at RESET_BUS command in ohci_devctl() on the linux-2.4
branch when I noticed something a little fishy.  (As much as I hate to
admit it, the patch that back ports the GASP stuff I sent a while ago is
the culprit.)

The following code fragment is enough to demonstrate what I'm talking
about:

	switch (cmd) {
	case RESET_BUS:
		DBGMSG(ohci->id, "devctl: Bus reset requested%s",
		       attempt_root ? " and attempting to become root" : "");
		set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
		//set_phy_reg_mask (ohci, 1, 0x40 | (attempt_root ? 0x80 : 0));
		switch (arg) {
		case SHORT_RESET:
			phy_reg = get_phy_reg(ohci, 5);
			phy_reg |= 0x40;
			set_phy_reg(ohci, 5, phy_reg); /* set ISBR */
			break;

In the code fragment above if the caller of *_devctl() wishes to
initiate a SHORT_RESET, the PHY chip register will end up having both
the long and short initiate bus reset bits set in their registers.  The
function call to set_phy_reg_mask() will initiate a long bus reset. 
This line should be moved to the default case of the "switch (arg)"
block so that existing 2.4 code will work as expected and code that
specifies the specific reset types (i.e. one part of nodemgr) will work
correctly.  The C++ style commented out line should just be removed.


-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




