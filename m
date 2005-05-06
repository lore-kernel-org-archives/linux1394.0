Message-Id: <41b61h$81mbia@mxip14a.cluster1.charter.net>
From: <russh347@charter.net>
Subject: raw1394_iso_multichannel_recv_init fails
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri May  6 14:41:52 2005
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is my third attempt to post this message (this time from a different account).  So, I apologize in advance if it shows up a few times.

Our multichannel receive application runs fine on 2.6.2/1124/139 but fails on 2.6.11/1282/154.

I've tracked the problem back as far as ohci1394_register_iso_tasklet, which complains that there is already a multichannel context.  Beyond that, simply loading the ohci1394 driver creates a multichannel receive context.

Why is the driver consuming the only available multichannel context?

Thanks,
Russel Hill




