Subject: ioctl on eth1394?
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1102388300.6743.8.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Dec  6 19:05:05 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: kinnebergsteve@acmsystems.com
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi Steve,

I am helping with some linux1394 kernel maintenance. As a first step, I
am analysing the diff of bitkeeper against our subversion rev 1224,
since that is what it is based on. Most of the changes to eth1394 were
trivial (e.g. use netdev_priv()) except one thing; it removes the ioctl
interface. Is that OK? I have not removed it from my working copy yet,
just commented out for testing.

Also, it sets the driver name to "eth1394" instead of "ip1394." While,
technically it is an IP implementation and not a ethernet
implementation, I think that was done to prevent confusion since the
module is named eth1394 and referred to that way everywhere else.

+-DRD-+





