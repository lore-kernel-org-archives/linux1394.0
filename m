From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Camera Synchronization
Message-ID: <Pine.GSO.4.50.0301181103550.29533-100000@blue.cs.yorku.ca>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Jan 18 08:12:02 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi all,

I was just wondering if anyone had ideas on how to ensure synchronization
between firewire cameras?

Basically, here is my situation.  I have 8 cameras.  2 PCs and 4 OHCI
cards.  So, I've split it so that each PC has 2 OHCI cards and 4 cameras
to make sure that I'm under the PCI bus bandwidth limitation.

How would you be able to synchronize all of these cameras?

I'm using the Unibrain Fire-i industrial cameras, and I'm sure that I've
seen somewhere that these cameras support a triggering mechanism, but
where would you supply the signal?

Is it possible to synchronize the cameras on a per PC basis?
If it isn't possible to synch all 8 cameras I could cope with synch'ing 4
of them on the same PC?  So, is it possible to synch cameras on different
OHCI cards?

Thanks,

-- Andrew




