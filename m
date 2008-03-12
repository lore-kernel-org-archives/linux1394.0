From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Race between fw_send_request and fw_flush_transactions?
Date: Tue, 11 Mar 2008 23:11:35 -0400
References: <200803080239.20048.jwilson@redhat.com>
In-Reply-To: <200803080239.20048.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803112311.36172.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Saturday 08 March 2008 02:39:19 am Jarod Wilson wrote:
> So... My laptop is behaving quite badly with firewire these days. For
> whatever reason, this thing seems to be quite prone to a race between
> fw_send_request() and fw_flush_transactions(). And I believe its not
> controller-specific, as I'm seeing it with both the on-board Ricoh
> controller and a PCI-e TI card (my docking station has a PCI-e slot).
>
> Basically, I'm hitting about a 95% failure rate trying to read config roms
> on freshly plugged in/powered up devices. Littering the code with debug
> output, I finally found that almost every time read_rom() tried to read
> rom[0] (via fw_send_request()), I'd wind up failing with an
> RCODE_CANCELLED, which is coming from fw_flush_transactions(). My
> investigation, combined with the note near the top of fw_send_request()
> about why we call mod_timer() lead me to believe we've definitely got a
> race condition here. Why I can only reproduce it on my laptop is beyond me
> though.

So as it turns out, its not actually a race between fw_send_request() and 
fw_flush_transactions(). The latter is doing just the right thing, as my 
laptop is actually falling down in ar_context_tasklet(), because its been 
handed a descriptor with a res_count that hasn't been updated at all... 
Exactly *why* that is happening is still to be determined.

For the record, this is a core 2 duo processor, running an x86_64 kernel, with 
4GB of RAM, which may or may not be relevant.

Also, it seems if I add GFP_DMA to the __get_free_page() call in 
ar_context_add_page(), I don't hit the non-updated d->res_count, but I'm not 
sure what negative implications that might have.

Testing w/a 32-bit kernel coming shortly...


-- 
Jarod Wilson
jwilson@redhat.com



