Message-ID: <47A61A7F.5070601@s5r6.in-berlin.de>
Date: Sun, 03 Feb 2008 20:48:15 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire-core: bugs in the topology code and in device parsing
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Here is a bug which I observed a few times now (very rarely though):

  - Something is plugged in, but the topology code tells the device
    management code to remove an existing node rather than to add a
    new node.  I haven't looked into the details yet.

Long known bug or missing feature:

  - Topology code + device management don't bother to rescan a node's
    ROM if that device issued a bus reset.
    https://bugzilla.redhat.com/show_bug.cgi?id=243210#c25
    So far I believe I have a hardware which is affected, hence should
    be able to fix this.
-- 
Stefan Richter
-=====-==--- --=- ---==
http://arcgraph.de/sr/



