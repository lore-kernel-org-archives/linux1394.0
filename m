Subject: csr1212 integration
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1057195454.9714.8065.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul  2 18:25:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

I'm starting to play around with integrating the 1394 stack and csr1212
code.  I've encountered a little problem and I'm hoping to get some
feedback.  The situation is this:

The initial Config ROM setup by the OHCI driver and the PCI Lynx driver
are quite different.  Since the 1394 code supports multiple 1394 host
adapters, it is possible to have 1 of each installed on a machine.  As a
result, there will need to be independent Config ROMs.

Allocation of 1394 address space is global, that is one allocation works
for all installed host adapters.

The problem is when the csr1212 code goes to generate a Config ROM
image, it may need to create an Extended ROM area.  Since the Config
ROMs for the OHCI and PCI Lynx host adapters are different, different
items will be placed in the Extended ROM area and different Extended ROM
sizes will be needed (or one host adapter may not even need an Extended
ROM area while the other does).

The easiest solution is to make allocation of the 1394 space to be on a
per host basis.  The downside to that solution is that all the highlevel
drivers will then need to allocate their address spaces during
add_host() for each host rather than once for all hosts at module
install.

If this is an acceptable solution, or someone has a better idea, please
let me know.

Thanks,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




