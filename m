Subject: Dual buffer mode
From: Mathew Spencer <Matthew.Spencer@eu.sony.com>
Message-Id: <1053020457.7638.5.camel@jeckle>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu May 15 10:35:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>

Hi all,

Has anyone out there had any success using Dual Buffer mode for
isochronous packet reception?  I am using a TI TSB43AB23 but get a Dead
Event 8 whenever I start the DMA context running.  Is there anything
subtle that I'm missing?  (By the way, I have remembered to set
ContextControl.dualBufferMode)

Regards,

Mat



*************************************************************************
The information contained in this message or any of its
attachments may be privileged and confidential and intended 
for the exclusive use of the addressee. If you are not the
addressee any disclosure, reproduction, distribution or other
dissemination or use of this communication is strictly prohibited
*************************************************************************



