From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Cameras and Hubs
Message-ID: <Pine.LNX.4.53.0306261123350.16383@nemesis.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jun 26 08:47:04 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I just wanted to post my experiences with cameras and hubs on firewire.
First off, I'm using the debian ppc 2.4.20-ben10 kernel on a G4 Powerbook.

As an experiment, I bought 2 firewire hubs, daisy chained them, had one
camera connected to the main hub and 2 cameras connected to the secondary
hub.

As it turns out, running gscanbus shows that the ohci card is not the root
node after connecting all of that while the computer is running.  But, a
bus reset fixes that.

Also, sometimes when hotplugging the 2 cameras into the secondary hub
last, only one of the cameras shows up.  It takes a few tries of plugging
and unplugging one of the cameras in order to actually get it to register
with the system.

Another interesting thing is that once in a while the ohci node disappears
when plugging in one of the hubs and the hub becomes root, but this only
happens once in a while.

Also of interest is that the bus topology is correct after a reboot and/or
a cold boot repeatedly.  So, this must be an issue with the code that
takes care of the hotplugging.

Just FYI.

-- Andrew



