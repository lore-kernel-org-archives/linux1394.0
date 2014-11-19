Date: Wed, 19 Nov 2014 12:48:41 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: ohci: replace vm_map_ram() with vmap()
Message-ID: <20141119124841.10c824ab@kant>
In-Reply-To: <54690451.3050902@ladisch.de>
References: <54690451.3050902@ladisch.de>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On Nov 16 Clemens Ladisch wrote:
> vm_map_ram() is intended for short-lived objects, so using it for the AR
> buffers could fragment address space, especially on a 32-bit machine.
> For an allocation that lives as long as the device, vmap() is the better
> choice.
[...]

Thanks, committed to linux1394.git.
-- 
Stefan Richter
-=====-====- =-== =--==
http://arcgraph.de/sr/



