Message-ID: <42543DBD.30300@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [PATCH] libraw1394: documentation clarification
References: <200504052311.j35NBoc9010225@einhorn.in-berlin.de> <1112811325.7324.7.camel@kino.dennedy.org>
In-Reply-To: <1112811325.7324.7.camel@kino.dennedy.org>
Content-Type: multipart/mixed;
 boundary="------------080306060305080608080301"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  6 12:51:56 2005
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

This is a multi-part message in MIME format.
--------------080306060305080608080301
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit

Dan Dennedy wrote:
> What I see in the patch is exclusive use of "Physical ID." All of the
> functions you changed  require a Node ID; they will not work if only
> supplied a Phy ID.

Well, that's because I guessed. Thanks. 3rd attempt:

- clarify inline documentation of 8 functions: node IDs are expected
- proper use of terms 'physical ID', 'node ID' in documentation
- explain which bus ID to use if no IEEE 1394.1 bridge is present
- fix FIXMEs in documentation

Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

--------------080306060305080608080301
Content-Type: text/x-patch;
 name="libraw1394-doc-clarification.diff"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline;
 filename="libraw1394-doc-clarification.diff"

Index: trunk/src/raw1394.h
===================================================================
--- trunk/src/raw1394.h	(Revision 154)
+++ trunk/src/raw1394.h	(Arbeitskopie)
@@ -824,7 +824,7 @@
 /**
  * raw1394_start_read - initiate a read transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @length: amount of data to read
  * @buffer: pointer to buffer where data will be saved
@@ -848,7 +848,7 @@
 /**
  * raw1394_start_write - initiate a write transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to write to
  * @length: amount of data to write
  * @data: pointer to data to be sent
@@ -872,7 +872,7 @@
 /**
  * raw1394_start_lock - initiate a 32-bit compare-swap lock transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
@@ -897,7 +897,7 @@
 /**
  * raw1394_start_lock64 - initiate a 64-bit compare-swap lock transaction
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
@@ -972,7 +972,7 @@
 /**
  * raw1394_read - send async read request to a node and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @length: amount of data to read in quadlets
  * @buffer: pointer to buffer where data will be saved
@@ -989,7 +989,7 @@
 /**
  * raw1394_write - send async write request to a node and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to write to
  * @length: amount of data to write in quadlets
  * @data: pointer to data to be sent
@@ -1006,7 +1006,7 @@
 /**
  * raw1394_lock - send 32-bit compare-swap lock request and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
@@ -1026,7 +1026,7 @@
 /**
  * raw1394_lock64 - send 64-bit compare-swap lock request and wait for response.
  * @handle: libraw1394 handle
- * @node: target node
+ * @node: target node ID
  * @addr: address to read from
  * @extcode: extended transaction code determining the lock operation
  * @data: data part of lock parameters
Index: trunk/doc/libraw1394.sgml
===================================================================
--- trunk/doc/libraw1394.sgml	(Revision 154)
+++ trunk/doc/libraw1394.sgml	(Arbeitskopie)
@@ -73,9 +73,9 @@
     </para>
 
     <para>
-      If you are familiar with CSR architectures (as defined in IEEE 1212
-      (FIXME?)), then you already know most of 1394, which is a CSR
-      implementation.
+      If you are familiar with CSR architectures (as defined in ISO/IEC 13213
+      (ANSI/IEEE 1212)), then you already know quite a bit of 1394, which is a
+      CSR implementation.
     </para>
 
     <sect1>
@@ -94,20 +94,30 @@
       <para>
 	A 1394 bus consists of up to 64 nodes (with multiple buses possibly
 	being connected, but that is outside of the scope of this document and
-	not completely standardized yet), each having a local address space with
-	48 bit wide addressing.  Each node is addressed with a 16 bit address,
-	which is further divided into a 10 bit bus ID and a 6 bit local node ID.
-	The highest value for both is a special value.  Bus ID equal to 1023
-	means "local bus" (the bus the node is connected to), node ID equal to
-	63 means "all nodes" (broadcast).
+	not completely standardized yet).  Each node is addressed with a 16 bit
+	address, which is further divided into a 10 bit bus ID and a 6 bit local
+	node number, the so-called physical ID.  The physical IDs are completely
+	dynamic and determined during the bus reset.  The highest values for
+	both are special values.  Bus ID equal to 1023 means "local bus" (the
+	bus the node is connected to), physical ID equal to 63 means "all nodes"
+	(broadcast).
       </para>
 
       <para>
+	The local bus ID 1023 is the only one that can be used unless IEEE
+	1394.1 bridge portals to more buses were available. Therefore the node
+	IDs have to be given as (1023&lt;&lt;6) | phy_ID.  (This is also true
+	if libraw1394 runs at a host which contains multiple 1394 bus adapters.
+	The local ID 1023 is valid on each of these buses. The Linux host
+	itself is no IEEE 1394.1 bridge.)
+      </para>
+
+      <para>
+	Each node has a local address space with 48 bit wide addressing.
 	The whole bus can thus be seen as a linear 64 bit address space by
-	concatenating the node address (most significant bits) and and node
+	concatenating the node ID (most significant bits) and local
 	address (least significant bits).  libraw1394 treats them separately in
 	function arguments to save the application some fiddling with the bits.
-	The node IDs are completely dynamic and determined during the bus reset.
       </para>
 
       <para>
@@ -156,23 +166,23 @@
 	The root node sends a SelfID grant on its first port connected to a
 	child.  If that is not a leaf node, it will itself forward the grant to
 	its first child.  When a leaf node gets a grant, it will pick the lowest
-	node ID not yet in use (starting with 0) and send out a SelfID packet
-	with its node ID and more information, then acknowledge the SelfID grant
-	to its parent, which will send a grant to its next child until it
-	configured all its children, then pick a node ID itself, send SelfID
+	physical ID not yet in use (starting with 0) and send out a SelfID packet
+	with its physical ID and more information, then acknowledge the SelfID
+	grant to its parent, which will send a grant to its next child until it
+	configured all its children, then pick a physical ID itself, send SelfID
 	packet and ack to parent.
       </para>
 
       <para>
-	After bus reset the used node IDs are in a sequential range with no
-	holes starting from 0 with the root node having the highest ID.  This
-	also means that node IDs can change for many or all nodes with the
+	After bus reset the used physical IDs are in a sequential range with no
+	holes starting from 0 up to the root node having the highest ID.  This
+	also means that physical IDs can change for many or all nodes with the
 	insertion of a new node or moving the role of root to another node.  In
 	libraw1394 all transactions are tagged automatically with a generation
 	number which is increased in every bus reset and transactions with an
 	obsolete generation will fail in order to avoid targetting the wrong
 	node.  Nodes have to be identified in a different way than their
-	volatile node IDs, namely by reading their globally unique ID (GUID)
+	volatile physical IDs, namely by reading their globally unique ID (GUID)
 	contained in the configuration ROM.
       </para>
     </sect1>
@@ -304,11 +314,11 @@
 	values (all channels free, all bandwidth minus some amount set aside for
 	asynchronous communication available), this has to happen since the
 	isochronous manager may have moved to another node.  Isochronous
-	transmissions may continue with the old allocations for a certain
-	(FIXME) amount of time.  During that time, the nodes have to reallocate
-	their resources and no new allocations are allowed to occur.  Only after
-	this period new allocations may be done, this avoids nodes losing their
-	allocations over a bus reset.
+	transmissions may continue with the old allocations for 1000ms. During
+	that time, the nodes have to reallocate	their resources and no new
+	allocations are allowed to occur.  Only after this period new
+	allocations may be done, this avoids nodes losing their	allocations over
+	a bus reset.
       </para>
 
       <para>

--------------080306060305080608080301--



