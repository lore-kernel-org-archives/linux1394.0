From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Question
Message-ID: <Pine.LNX.4.50.0301231220280.20016-100000@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan 23 09:27:01 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I have built an application that uses 8 firewire cameras and the dc1394
library... because of bandwidth issues, I've separated the cameras onto 2
PCs and networked them together.  This has actually created other problems
and would like to connect all 8 cameras to the same PC.

Basically, does anyone know of any OHCI cards, that support linux, that
actually run at the 66MHz bus speed and are either 32bit or 64bit cards?
Note that this is more than simply "fitting" into a 66MHz bus slot, the
cards must actually run at 66MHz.  The reason is, that we have a PC with a
64-bit 66MHz PCI bus that we want to use for this project.  Mathematically
it has sufficient bandwidth but we need a card that supports this
interface.

If anyone has any ideas, I would love to hear them.

Thank you very much,

-- Andrew




