From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Hanging on dc1394_dma_multi_capture
Message-ID: <Pine.LNX.4.56.0308141502540.2333@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug 14 12:33:01 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

Has anyone experienced hanging after some time when calling
dc1394_dma_multi_capture repeatedly?

I am using kernel version 2.4.21 and the latest libdc1394 .  I have 3
IIDC cameras connected to the bus and am displaying the images using
openGL.

The problem I'm having right now is that after some time which is
unpredictable it seems to hang indefinitely when trying to capture
images from the cameras.  Typically it happens between 5000 and 20000
captured frames but seems totally random.

Any ideas?

-- Andrew





