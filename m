From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: libraw1394 problems
Message-ID: <20040128133548.GC11640@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 28 14:19:58 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hello, 

I encounter a problem with libraw1394: 

I have a video capture device which converts analog video to digital and sends it over the 1394 bus. 

I receive the data with raw1394 and the rawiso interface. The device also accepts FCP commands which are 
answered by FCP response packets and handled by an FCP handler. 

Now if I send lots of FCP packets to the device, I get bogus data in the isoch handler. length, channel, tag 
and the other fields contain wrong values and the data pointer points to a bogus location. 
What could be the reason for this?

I should add that I could imagine that the converter sends malformed packets in the isoch stream while I send the 
devices settings. ( The device is rather primitive: The video chip is directly connected to a 1394 link chip. There 
are no buffers and no controlling DSP so if the video chip does something odd, the link chip may also behave strange ). 

Has anybody ever seen this before? Any ideas on how to handle such a situation?


 -Arne





