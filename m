From: John Stanley <stanley@peak.org>
Subject: Resets by leaf nodes
Message-ID: <Pine.LNX.4.53.0311031046340.1435@a.shell.peak.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  3 10:58:20 2003
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have three Sony DFW-X700 cameras connected to a bus and am seeing 
intermittent bus resets. Sometimes a large number of them. This 
occasionally confuses the Linux driver into not being the root node.
When it stops being root, cameras stop working, and sometimes the cameras 
are confused enough that they don't know who they are (can't read the 
registers to get the UID.)

Specifics: Linux RedHat 9, latest 1394 drivers from the tarball. PC 
connects to an Arvoo fiberoptic interface, which goes via fiber to
its brother Arvoo 100 feet away. One camera is connected directly to the 
Arvoo at the far end. The other port from the far Arvoo is connected to an 
IOGear three port hub, which then feeds two more cameras. 

The cameras are running at 2 Hz, 1024x768 YUV422. The Arvoo powers one 
camera, the hub powers the other two.

When resets occur, a scan of the topomap shows that all three cameras and 
the hub have their init flag set (as if all four were the source of the 
reset.) The Arvoo does not have its init set. 

I've replaced the hub. 

Has anyone seen this kind of thing and know why it happens, and more
importantly, does anyone know how to stop it?



