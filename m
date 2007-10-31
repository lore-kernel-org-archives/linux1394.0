Message-ID: <4729023B.9030703@s5r6.in-berlin.de>
Date: Wed, 31 Oct 2007 23:31:23 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: firewire-core: "initiated reset" bit in self IDs not honored
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@bitplanet.net>

Unless I'm missing something, the firewire-core does not
  - read the "initiated reset" flag of the selfID,
  - re-read the config ROM of a node which initiated the reset.
I will try to fix this up eventually.
-- 
Stefan Richter
-=====-=-=== =-=- =====
http://arcgraph.de/sr/



