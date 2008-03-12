From: Jarod Wilson <jwilson@redhat.com>
Subject: Re: Race between fw_send_request and fw_flush_transactions?
Date: Wed, 12 Mar 2008 00:40:10 -0400
References: <200803080239.20048.jwilson@redhat.com>
	<200803112311.36172.jwilson@redhat.com>
In-Reply-To: <200803112311.36172.jwilson@redhat.com>
MIME-Version: 1.0
Message-Id: <200803120040.10557.jwilson@redhat.com>
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Tuesday 11 March 2008 11:11:35 pm Jarod Wilson wrote:
> So as it turns out, its not actually a race between fw_send_request() and
> fw_flush_transactions(). The latter is doing just the right thing, as my
> laptop is actually falling down in ar_context_tasklet(), because its been
> handed a descriptor with a res_count that hasn't been updated at all...
> Exactly *why* that is happening is still to be determined.
>
> For the record, this is a core 2 duo processor, running an x86_64 kernel,
> with 4GB of RAM, which may or may not be relevant.
>
> Also, it seems if I add GFP_DMA to the __get_free_page() call in
> ar_context_add_page(), I don't hit the non-updated d->res_count, but I'm
> not sure what negative implications that might have.
>
> Testing w/a 32-bit kernel coming shortly...

...which worked just fine each of a half dozen tries or so. But thanks to some 
pointers from David, I've got what appears to be a 
better-than-setting-GFP_DMA fix together...

-- 
Jarod Wilson
jwilson@redhat.com



