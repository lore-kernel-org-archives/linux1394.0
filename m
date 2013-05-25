Date: Sat, 25 May 2013 22:47:35 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: function call fw_iso_resource_mange(..) (core-iso.c) does not
	return
Message-ID: <20130525224735.2471ce72@stein>
In-Reply-To: <20130525215810.2c7c2339@stein>
References: <8ac7ca3200325ddf85ba57aa6d000f70@gatzka.org>
	<519BA6AC.1080600@hurleysoftware.com>
	<20130521231847.GA6985@mtj.dyndns.org>
	<20130522094840.472b263e@stein>
	<51145028d1c880d68e0a88d863faa71c@gatzka.org>
	<20130522145808.1ec7bea7@stein>
	<b41fcb8e7f7deafe8f8f4c708daf81d4@gatzka.org>
	<519CC676.2010905@hurleysoftware.com>
	<dfd19a9e21dd71a7a55c4d8eff021d80@gatzka.org>
	<51A0A897.4060705@hurleysoftware.com>
	<20130525215810.2c7c2339@stein>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On May 25 Stefan Richter wrote:
> fw_core_remove_card() has got a huge catch-all wait_for_completion() in it
> which among else needs all worklets to come to an end.  But the worklets
> on the other hand obviously do not depend on fw_core_remove_card() to
> progress.

There is a different deadlock still in firewire-ohci::pci_remove() ->
firewire-core::fw_core_remove_card().  pci_remove() needs to invalidate
ohci->generation and flush the AT DMAs somewhere in the middle of 
fw_core_remove_card()'s current implementation.
-- 
Stefan Richter
-=====-===-= -=-= ==--=
http://arcgraph.de/sr/



