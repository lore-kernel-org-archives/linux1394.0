Subject: Re: [PATCH 0/7] First version of a VHCI driver for juju stack.
From: Marcel Holtmann <marcel@holtmann.org>
In-Reply-To: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
Date: Sun, 07 Oct 2007 10:48:11 +0200
Message-Id: <1191746891.10698.179.camel@violet>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Yann Dirson <ydirson@altern.org>
Cc: linux1394-devel@lists.sourceforge.net

Yann,

> The following series is oriented towards the implementation of a virtual 1394 bus.
> Please see the commit message for more details on the VHCI status.

do you mind _not_ naming it VHCI? The Bluetooth stack already provides a
driver that is named VHCI. It is for the HCI emulation of the Bluetooth
HCI interface.

Regards

Marcel





