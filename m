In-Reply-To: <1096820868.14797.11.camel@localhost.localdomain>
References: <A95D9148-14CC-11D9-B1A4-003065DBFE3C@dbengines.com> <1096792690.982.12.camel@spiff> <1096820868.14797.11.camel@localhost.localdomain>
Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <72865EB6-164B-11D9-B1A4-003065DBFE3C@dbengines.com>
From: John Galloway <jrg@dbengines.com>
Subject: dc1394_vloopback not working with vloopback module
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct  4 14:27:05 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>, Damien Douxchamps <damien@douxchamps.net>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

dc1394_vloopback seems to have exactly the same results
as with coriander.  Neitehr has yet worked for me with
the vloopback v4l module.

dc1394_vloopback built fine after I added a
#include <linux/compiler.h>
as my build env does is not doing so automatically
as seems to be expected by the 2.6 includes, but that
seems to have worked fine (is this suspicious?)

dc1394_vloopback finds the camera, and if the vloopback
module is not installed it then exits, and all is still
well.   If the vloopback module is installed, v4l-info
reports things fine, as long as dc1394_vloopback is not
yet running, but once it is running then v4l-info hangs
and stays hung even after dc1394_vloopback exits (and it
remains killable).

I don't have /proc/video setup so I just use
--vloopback=/dev/video0, is this suspicious?  do I need
/proc/video/vloopback/vloopbacks ?)

The system is still operational at this point and top shows
dc1394_vloopback using no cpu time. Once a v4l-info is hung
then even after dcl1394_vloopback exits, new v4l-info commands
will aslo hang (as will xawtv).

Suggestions?

kernel 2.6.8.1
vloopback.ko 0.91-patch (from Damien which works for him it seems)
libdc1394 1.0.0
Dell 4600 P4 2.6hz
Apple iSight Camera
Belkin/lucent 1394 board

On Oct 3, 2004, at 9:27 AM, Dan Dennedy wrote:




