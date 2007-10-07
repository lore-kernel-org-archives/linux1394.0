Message-ID: <4708A9E7.9030808@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 11:41:59 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH 0/7] First version of a VHCI driver for juju stack.
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<1191746891.10698.179.camel@violet>
In-Reply-To: <1191746891.10698.179.camel@violet>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Marcel Holtmann <marcel@holtmann.org>
Cc: linux1394-devel@lists.sourceforge.net, Yann Dirson <ydirson@altern.org>

Marcel Holtmann wrote:
> do you mind _not_ naming it VHCI? The Bluetooth stack already provides a
> driver that is named VHCI. It is for the HCI emulation of the Bluetooth
> HCI interface.

So it's similarly overloaded as the acronym "OHCI"...  However, the
module names firewire-[ov]hci are quite clear, as are the paths of the
source files.  And Yann uses the V in VHCI with the same meaning as the
Bluetooth stack does.
-- 
Stefan Richter
-=====-=-=== =-=- --===
http://arcgraph.de/sr/



