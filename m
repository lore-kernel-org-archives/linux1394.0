Subject: RE: creative zen firewire driver
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <LCEIIHMNDMMNBIKJGOEKKECJDJAA.mattp@lsil.com>
References: <LCEIIHMNDMMNBIKJGOEKKECJDJAA.mattp@lsil.com>
Message-Id: <1048553704.9636.41.camel@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 24 16:57:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: nikos_kalogridis@yahoo.gr
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-03-24 at 17:15, Matt Pujol wrote:
> It's quite possible that they used a "creative" technique when doing their
> ConfigROM.  I'm wondering if you can capture a dump of the ConfigROM as the
> Linux driver reads it, or see how it shows up in Device Manager on a Windows
> box.

Good point; it could be a Linux driver error parsing configROM, and
Creative could still be using sbp2 but not identifying as such in
configROM. Instead of writing a special image dump program, you could
use, for an alternative, librom1394 in the libavc1394 project
(http://sf.net/projects/libavc1394/). There is a debug flag in
librom1394 you can enable to show directory keys and values for even
unknown keys. It contains a test program called romtest. Also, you could
just hack ieee1394/nodemgr.c to force your device to be associated with
the sbp2 driver thereby causing an attempt to login to the device.






