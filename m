Subject: rawiso device driver side api question
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Message-Id: <1044576379.14324.737.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb  6 16:07:02 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: dmass@maasdigital.com
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Dan,

I'm currently working on a driver for TI's TSB12LV32 link layer chip,
which is a non-PCI 1394 chip for use in embedded systems.  I'm just
getting into the iso receive portion of the driver and was wondering
about the *_iso_recv_set_channel_mask() functionality.  I see that it 
has a direct correlation with the OHCI capabilities, but I'm wondering
how generic that really is.  The chip I'm working with does not have
such functionality and I'm not certain that the PCILynx does either. 
(Could a PCILynx expert jump in and clarify?)  I'm wondering why this
functionality is exposed in, what appears to me, an OHCI centric
manner.  If there is a need for this type of interface, is there
possibly a more generic way to do this?


Thanks for any enlightenment you can provide,
-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve@acmsystems.com




