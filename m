Subject: Example ISO send/recv?
From: Mike Anderson <mike@ThePTRGroup.com>
Reply-To: mike@ThePTRGroup.com
Message-Id: <1042607835.3913.4.camel@defiant>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jan 14 21:19:05 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Greetings!

   So sorry to bug the list, but I'm trying to determine the best 
way to set up a simple Isochronous send/recv between two machines on
1394. Should I use the OHCI API or the libraw API?  Does anyone have any
pieces of sample code about that would demonstrate a send/recv using
ISOC between two machines?  I don't need anything as sophisticated as
the Ether1394, as the 802.15.3 (Ultra WideBand) modems that I'm testing
have ISOC only interfaces on them.  So, what I'm looking for is really
just a high-speed, unidirectional serial port via 1394.

TIA,

Mike

-- 
=======================================================
       T h e   P T R   G r o u p,   I n c.
=======================================================
       Embedded, Real-Time Solutions and Training

Mike Anderson             mailto:mike@ThePTRGroup.com
Chief Scientist           http://www.ThePTRGroup.com
C: (703) 585-9384         V: (703) 430-3748
=======================================================
"Software development is like making a baby...
 You can't make a baby in one month by impregnating
 nine women.  Some things just take time."





