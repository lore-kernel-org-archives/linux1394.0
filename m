Subject: Oracle patches
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1038416920.19637.513.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 27 09:18:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

Has anyone else looked at the Oracle Linux1394 patches posted in their
CVS? I just looked. They made the nodemgr read_businfo_block() try a
little harder instead of failing immediately. Also, they added some
additional bus reset handling to sbp2 through the
hpsb_highlevel_op.host_reset.





