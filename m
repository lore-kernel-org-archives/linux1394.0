From: Andrew Morton <akpm@osdl.org>
Subject: Re: [2.6.7-mm1] Firewire sbp2 problem
Message-Id: <20040621040741.7a07d160.akpm@osdl.org>
In-Reply-To: <200406210125.23577.andre@eisenbach.com>
References: <200406210125.23577.andre@eisenbach.com>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 21 04:09:02 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Andre Eisenbach <andre@eisenbach.com>
Cc: linux1394-devel@lists.sourceforge.net, linux-acpi@intel.com

(switched mailing lists)

Andre Eisenbach <andre@eisenbach.com> wrote:
>
> Hey there! 
>  
>  I have a firewire hard drive which I have previously used with an earlier 
> kernel. However, after a recent OS reinstall, I cannot access the drive 
> anymore. 

There are no 1394 changes in 2.6.7-mm1.  Does 2.6.7 work OK?

This may be an ACPI-style problem.  Please capture the entire dmesg output
from a working 2.6 kernel and a malfunctioning 2.6 kernel with:

good kernel:	dmesg -s 1000000 > good
bad kernel:	dmesg -s 1000000 > bad

and send us the output from

	diff -u good bad

Thanks.


>  Here is the related dmsg output: 
>  
> ieee1394: raw1394: /dev/raw1394 device initialized 
>  ieee1394: Host added: ID:BUS[0-00:1023]  GUID[000bcd009e53243d] 
>  ieee1394: Error parsing configrom for node 0-01:1023 
>  ieee1394: The root node is not cycle master capable; selecting a new root 
> node and resetting... 
>  ieee1394: Error parsing configrom for node 0-00:1023 
>  ieee1394: Node changed: 0-00:1023 -> 0-01:1023 
>  sbp2: $Rev: 1219 $ Ben Collins <bcollins@debian.org>
> 
>  Note that there is no further report from sbp2. Nothing happens. 
>  
>  I'm using kernel 2.6.7-mm1. 
>  
>  IEEE1394 related config options: 
> 
> # IEEE 1394 (FireWire) support 
>  CONFIG_IEEE1394=y 
>  # CONFIG_IEEE1394_VERBOSEDEBUG is not set 
>  CONFIG_IEEE1394_OUI_DB=y 
>  # CONFIG_IEEE1394_EXTRA_CONFIG_ROMS is not set 
>  CONFIG_IEEE1394_PCILYNX=y 
>  CONFIG_IEEE1394_OHCI1394=y 
>  CONFIG_IEEE1394_VIDEO1394=y 
>  CONFIG_IEEE1394_SBP2=m 
>  # CONFIG_IEEE1394_SBP2_PHYS_DMA is not set 
>  # CONFIG_IEEE1394_ETH1394 is not set 
>  CONFIG_IEEE1394_DV1394=y 
>  CONFIG_IEEE1394_RAWIO=y 
>  # CONFIG_IEEE1394_CMP is not set
> 
>  
>  SCSI related: 
>  
> CONFIG_BLK_DEV_IDESCSI=y 
>  CONFIG_SCSI=y 
>  CONFIG_SCSI_PROC_FS=y 
>  CONFIG_BLK_DEV_SD=y
> 
>  
>  Dont know what to do anymore  
>  The firewire hard drive contains the backup of my previous gentoo 
> installation. I *need* that data . 
>  
>  Thanks for your help...
> -
> To unsubscribe from this list: send the line "unsubscribe linux-kernel" in
> the body of a message to majordomo@vger.kernel.org
> More majordomo info at  http://vger.kernel.org/majordomo-info.html
> Please read the FAQ at  http://www.tux.org/lkml/



