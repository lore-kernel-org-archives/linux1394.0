From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: sbp2 inquiry hack; nodemgr oopses with DViCO Momobay
Message-ID: <20030323165244.A22047@morpheus>
References: <20030322192844.A19685@morpheus> <200303231824.h2NINxdk005140@hirsch.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <200303231824.h2NINxdk005140@hirsch.in-berlin.de>; from stefanr@s5r6.in-berlin.de on Sun, Mar 23, 2003 at 07:25:19PM +0100
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Mar 23 13:53:32 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

* Stefan Richter (stefanr@s5r6.in-berlin.de) wrote:
> Code;  ca8f1737 <[ieee1394]nodemgr_node_probe_cleanup+27/34>
> 00000000 <_EIP>:
> Code;  ca8f1737 <[ieee1394]nodemgr_node_probe_cleanup+27/34>   <=====
>    0:   8b 18                     mov    (%eax),%ebx   <=====
> Code;  ca8f1739 <[ieee1394]nodemgr_node_probe_cleanup+29/34>
>    2:   3d 54 4c 8f ca            cmp    $0xca8f4c54,%eax
> Code;  ca8f173e <[ieee1394]nodemgr_node_probe_cleanup+2e/34>
>    7:   75 e2                     jne    ffffffeb <_EIP+0xffffffeb> ca8f1722 <[ieee1394]nodemgr_node_probe_cleanup+12/34>

As far as I can tell, this means 'node_list' was corrupt. (probably a
node_entry was freed without removing it from the list). 

I haven't worked on the nodemgr code so I can't really trace it
further - Ben or anyone else want to look at this?

If it's any comfort, I have occasionally seen similar crashes myself
(having to do with nodemgr node entries that are freed while still
being referenced from somewhere else)...

Regards,
Dan




