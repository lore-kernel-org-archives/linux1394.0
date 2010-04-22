From: Peter Hurley <phurley@charter.net>
Subject: [PATCH libraw1394] Fixed stale reset data when driver doesn't send
	bus reset
Date: Thu, 22 Apr 2010 12:22:18 -0400
Message-Id: <1271953338-5014-1-git-send-email-phurley@charter.net>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

When the kernel driver discovers skipped bus generations, it doesn't send
bus resets to the clients (the /dev nodes have been destroyed). Here's a
log showing the kernel event sequence:

<< unplugged cable >>

firewire_ohci: 1 selfIDs, generation 77, local node ID ffc0
firewire_ohci: selfID 0: 807f8852, phy 0 [--.] S400 gc=63 +0W Lci

<< plugged cable back in >>

firewire_ohci: 2 selfIDs, generation 79, local node ID ffc0
firewire_ohci: selfID 0: 807f8890, phy 0 [p-.] S400 gc=63 +0W Lc
firewire_ohci: selfID 0: 817f8cd6, phy 1 [c--] S400 gc=63 -3W Lci
firewire_core: skipped bus generations, destroying all nodes
firewire_ohci: 2 selfIDs, generation 80, local node ID ffc0
firewire_ohci: selfID 0: 80458890, phy 0 [p-.] S400 gc=5 +0W Lc
firewire_ohci: selfID 0: 81458cd6, phy 1 [c--] S400 gc=5 -3W Lci
firewire_core: BM lock failed, making local node (ffc0) root.
firewire_core: phy config: card 0, new root=ffc0, gap_count=5
firewire_ohci: 2 selfIDs, generation 81, local node ID ffc1
firewire_ohci: selfID 0: 80458c94, phy 0 [p--] S400 gc=5 -3W Lc
firewire_ohci: selfID 0: 814588d2, phy 1 [c-.] S400 gc=5 +0W Lci
firewire_ohci: 2 selfIDs, generation 82, local node ID ffc0
firewire_ohci: selfID 0: 80458890, phy 0 [p-.] S400 gc=5 +0W Lc
firewire_ohci: selfID 0: 81458cd6, phy 1 [c--] S400 gc=5 -3W Lci
firewire_core: BM lock failed, making local node (ffc0) root.
firewire_core: phy config: card 0, new root=ffc0, gap_count=5
firewire_ohci: 2 selfIDs, generation 83, local node ID ffc1
firewire_ohci: selfID 0: 80458c94, phy 0 [p--] S400 gc=5 -3W Lc
firewire_ohci: selfID 0: 814588d2, phy 1 [c-.] S400 gc=5 +0W Lci
firewire_core: BM lock failed, making local node (ffc1) root.
firewire_core: created device fw0: GUID 0800460301c2d69e, S400, 2 config ROM retries
firewire_core: created device fw1: GUID 00053d00807ac5b4, S400, 2 config ROM retries

Both machines were running 2.6.33.  (It's moderately amusing seeing all
the bus resets as each juju node ruthlessly tries to bus-master).

This patch to libraw1394 updates its internal data when getting the inotify.

There's also a minor fix to update the local_device field on bus reset.

=============================================

Under certain circumstances, the kernel driver doesn't send a bus
reset event. For example, when a bus reset generation has been skipped,
the kernel driver deletes all nodes and rebuilds the bus tree. To catch
these cases, the current bus state is updated during inotify handling
(when the /dev node has been added).
---
 src/fw.c |   29 +++++++++++++++++++++++++++++
 1 files changed, 29 insertions(+), 0 deletions(-)

diff --git a/src/fw.c b/src/fw.c
index d525ac9..8527c7b 100644
--- a/src/fw.c
+++ b/src/fw.c
@@ -284,6 +284,7 @@ handle_device_event(raw1394handle_t handle,
 		if (u->bus_reset.node_id != u->bus_reset.local_node_id)
 			return 0;
 
+		fwhandle->local_device = &fwhandle->devices[i];
 		memcpy(&fwhandle->reset, &u->bus_reset, sizeof fwhandle->reset);
 		return fwhandle->bus_reset_handler(handle,
 						 u->bus_reset.generation);
@@ -388,6 +389,16 @@ handle_inotify(raw1394handle_t handle, struct epoll_closure *ec,
 		return -1;
 	}
 
+	if (reset.node_id != reset.local_node_id)
+		return 0;
+	
+	fwhandle->local_device = &fwhandle->devices[i];
+
+	if (fwhandle->generation != reset.generation) {
+		memcpy(&fwhandle->reset, &reset, sizeof(reset));
+		return fwhandle->bus_reset_handler(handle, reset.generation);
+	}
+
 	return 0;
 }




