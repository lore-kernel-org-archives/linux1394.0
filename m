Subject: Re: [PATCH 0/7] First version of a VHCI driver for juju stack.
From: Marcel Holtmann <marcel@holtmann.org>
In-Reply-To: <4708A9E7.9030808@s5r6.in-berlin.de>
References: <20071006194144.29219.90068.stgit@gandelf.nowhere.earth>
	<1191746891.10698.179.camel@violet>
	<4708A9E7.9030808@s5r6.in-berlin.de>
Date: Sun, 07 Oct 2007 12:00:44 +0200
Message-Id: <1191751244.10698.193.camel@violet>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, Yann Dirson <ydirson@altern.org>

Hi Stefan,

> > do you mind _not_ naming it VHCI? The Bluetooth stack already provides a
> > driver that is named VHCI. It is for the HCI emulation of the Bluetooth
> > HCI interface.
> 
> So it's similarly overloaded as the acronym "OHCI"...  However, the
> module names firewire-[ov]hci are quite clear, as are the paths of the
> source files.  And Yann uses the V in VHCI with the same meaning as the
> Bluetooth stack does.

there exists also a VHCI for the USB stack ;)

If the module names have a prefix we should never run into problems.
Please make sure that all functions or variables starting with vhci_ are
static.

Regards

Marcel





