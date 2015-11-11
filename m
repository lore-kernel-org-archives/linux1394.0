Date: Wed, 11 Nov 2015 19:02:28 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: [git pull] FireWire (IEEE 1394) update post v4.3
Message-ID: <20151111190228.3cff102a@kant>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

Linus,

please pull from the tag "firewire-update" at

    git://git.kernel.org/pub/scm/linux/kernel/git/ieee1394/linux1394.git firewire-update

to receive the following IEEE 1394 subsystem patch:

  - Work around JMicron initialization quirk.
    Affected isochronous transmission, e.g. audio via FFADO or ALSA.

Stefan Richter (1):
      firewire: ohci: fix JMicron JMB38x IT context discovery

 drivers/firewire/ohci.c | 5 +++++
 1 file changed, 5 insertions(+)

Thanks,
-- 
Stefan Richter
-=====-===== =-== -=-==
http://arcgraph.de/sr/



