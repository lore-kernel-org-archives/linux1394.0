Message-ID: <47D419DC.6020702@s5r6.in-berlin.de>
Date: Sun, 09 Mar 2008 18:09:48 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: busy_timeout register defaults
References: <200803060015.40357.jwilson@redhat.com>	<47D186C9.5070209@s5r6.in-berlin.de>	<200803071420.22014.jwilson@redhat.com>
	<200803090117.05873.jwilson@redhat.com>
In-Reply-To: <200803090117.05873.jwilson@redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jarod Wilson <jwilson@redhat.com>
Cc: linux1394-devel@lists.sourceforge.net

Jarod Wilson wrote:
> Stefan, I wonder if there might be an Apple firmware update that corrects this 
> on your end?

EFI firmware and SMC firmware are the same as the last ones available 
from Apple.  I am not aware of any other updates.

> Running dmidecode on mine says:
> 
> BIOS Information
>         Vendor: Apple Computer, Inc.
>         Version:     MM11.88Z.0055.B08.0610121326
>         Release Date: 10/12/06
> 
> Its a Core Duo 1.66GHz model, purchased maybe about a year ago...

Handle 0x0000, DMI type 0, 24 bytes
BIOS Information
         Vendor: Apple Computer, Inc.
         Version:     MM11.88Z.0055.B08.0610121326
         Release Date: 10/12/06
         ...
Handle 0x0001, DMI type 1, 27 bytes
System Information
         Manufacturer: Apple Computer, Inc.
         Product Name: Macmini1,1
         Version: 1.0
         ...
Handle 0x0002, DMI type 2, 16 bytes
Base Board Information
         Manufacturer: Apple Computer, Inc.
         Product Name: Mac-F4208EC8
         Version: PVT
         ...
Handle 0x010D, DMI type 8, 9 bytes
Port Connector Information
         Internal Reference Designator: None
         Internal Connector Type: None
         External Reference Designator: FireWire0
         External Connector Type: IEEE 1394
         Port Type: Firewire (IEEE P1394)

Shipped in 10/2006, was a Core Duo 1.66, grew a Core 2 Duo in the meantime.
-- 
Stefan Richter
-=====-=-=== -=-= -==-=
http://arcgraph.de/sr/



