From: Jarod Wilson <jwilson@redhat.com>
Subject: Race between fw_send_request and fw_flush_transactions?
Date: Sat, 8 Mar 2008 02:39:19 -0500
MIME-Version: 1.0
Message-Id: <200803080239.20048.jwilson@redhat.com>
Content-Type: text/plain;
  charset="us-ascii"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

So... My laptop is behaving quite badly with firewire these days. For whatever 
reason, this thing seems to be quite prone to a race between 
fw_send_request() and fw_flush_transactions(). And I believe its not 
controller-specific, as I'm seeing it with both the on-board Ricoh controller 
and a PCI-e TI card (my docking station has a PCI-e slot).

Basically, I'm hitting about a 95% failure rate trying to read config roms on 
freshly plugged in/powered up devices. Littering the code with debug output, 
I finally found that almost every time read_rom() tried to read rom[0] (via 
fw_send_request()), I'd wind up failing with an RCODE_CANCELLED, which is 
coming from fw_flush_transactions(). My investigation, combined with the note 
near the top of fw_send_request() about why we call mod_timer() lead me to 
believe we've definitely got a race condition here. Why I can only reproduce 
it on my laptop is beyond me though.

Anyone got any ideas offhand? Bed time for me now, will probably poke more 
tomorrow evening...

-- 
Jarod Wilson
jwilson@redhat.com



