Message-ID: <47D2B36B.7020203@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 16:40:27 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>
	<47D2A309.1080105@s5r6.in-berlin.de>
	<47D2AF3D.7060501@s5r6.in-berlin.de>
In-Reply-To: <47D2AF3D.7060501@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

I wrote:
> This clause also has a "should" requirement on not re-using a tlabel

...of an /expired/ request to the same node...

> before twice the split timeout.  I think this is not even implemented in 
> the old drivers.
> 
> Ah, and tlabels:  fw-core allocates tlabels simplistically per card 
> instead of per node, thus potentially producing more RCODE_SEND_ERRORs 
> on a bus with several busy responders than necessary.

...and further increasing the danger of reusing a tlabel of an expired 
request to the same node too early.
-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/



