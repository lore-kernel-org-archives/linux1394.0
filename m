From: Arne Caspari <arnem@informatik.uni-bremen.de>
Subject: raw1394 hangs
Message-ID: <20040909094623.GA9795@localhost>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Sep  9 02:48:50 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394 devel <linux1394-devel@lists.sourceforge.net>

Hi List!

I have the following issue with raw1394: 

If I terminate the application while raw1394 waits for a response from a device ( eg. I press Ctrl-C ), the complete system freezes. 

This is on Debian PPC, kernel 2.6.7. 

Has anybody seen this issue on other systems too? 

 -Arne







