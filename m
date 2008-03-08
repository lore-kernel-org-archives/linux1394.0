Message-ID: <47D2C1C9.3090302@s5r6.in-berlin.de>
Date: Sat, 08 Mar 2008 17:41:45 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Race between fw_send_request and fw_flush_transactions?
References: <200803080239.20048.jwilson@redhat.com>
In-Reply-To: <200803080239.20048.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Basically, I'm hitting about a 95% failure rate trying to read config roms on 
> freshly plugged in/powered up devices.

I found a hardware combination here which is "giving up on config rom" 
all the time when I plug a certain bus powered device into a hub.  The 
failures happen with RCODE_CANCELLED at different seemingly random ROM 
indexes.

These failures do not happen if I plug that device directly into the PC, 
or if I unload and reload firewire-ohci.
-- 
Stefan Richter
-=====-==--- --== -=---
http://arcgraph.de/sr/



