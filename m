Subject: eth1394 needs a hack
Message-ID: <smsovjj2.1121066022.9737200.khali@localhost>
From: "Jean Delvare" <khali@linux-fr.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 11 01:22:14 2005
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

Yesterday I tried to establish a network connection between two systems
using on-board ieee1394 devices. One system got it working directly, but
the other system, which has an ieee1394b device, required me to hack the
eth1394 driver as described here:

http://sourceforge.net/mailarchive/message.php?msg_id=3D9950600

The post says it is only a hack, so I understand it shouldn't be applied
to mainstream. But what would the correct fix be? I'd like to get it to
work permanently for everyone in my situation, but I don't know anything
about the Linux ieee1394 drivers. Any hint or pointer welcome.

Thanks,
--
Jean Delvare



