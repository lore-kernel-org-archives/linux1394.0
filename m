From: Manish Singh <manish.singh@oracle.com>
Subject: Non-unique GUIDs on some hardware
Message-ID: <20040323023343.GA15066@ca-server1.us.oracle.com>
Reply-To: Manish Singh <manish.singh@oracle.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 22 18:34:06 2004
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

So lately I've gotten a couple reports of people having trouble doing
shared disk with firewire, due to sbp2 devices rejecting logins from
multiple nodes. This is because some firewire hardware advertises the
same GUID for more than one physical device. The SBP2 spec explicitly
disallows more than one login from a single GUID.

Is there any way this can be worked around? I tried the obvious of
overriding the GUID put into the bus info block in ohci_init_config_rom,
but the GUID advertised externally was still the same. Writing to
the OHCI registers didn't work either (and my reading of the standard
seems to disallow it anyway).

I'm a bit confused since I thought the bus info block was where the GUID
was read from for other nodes. Does firmware not allow that to change?

-Manish



