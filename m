Subject: just found the async write bug
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1035845825.729.47.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 15:04:02 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel <linux1394-devel@lists.sourceforge.net>

The bug afflicted quadlet writes. All data, regardless of size, was
being put into the data field of the packet. However, in the case of
quadlet, it must be put into the last quadlet of the header. I fixed it
in subversion.

I do not know how Kurt Konolige was able to make it work depending upon
version of libraw1394. It was simply broken. Perhaps he was just mislead
and not as knee deep in the various versions I am working with. I
successfully tested my change against libraw1394-0.9 and current svn
version of libraw1394 (merged weihs branch).

+-DRD-+





